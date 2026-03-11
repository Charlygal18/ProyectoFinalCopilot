package com.ejemplo.proyectomovil.ui.adapter

import android.view.LayoutInflater
import android.view.ViewGroup
import androidx.recyclerview.widget.RecyclerView
import com.ejemplo.proyectomovil.databinding.ItemNewsBinding
import com.ejemplo.proyectomovil.data.model.Article
import com.ejemplo.proyectomovil.utils.Logger

/**
 * Adapter para mostrar una lista de artículos de noticias de NewsAPI
 */
class NewsAdapter(
    private val newsList: List<Article>,
    private val onNewsClick: (Article) -> Unit = {}
) : RecyclerView.Adapter<NewsAdapter.NewsViewHolder>() {

    inner class NewsViewHolder(private val binding: ItemNewsBinding) :
        RecyclerView.ViewHolder(binding.root) {

        fun bind(article: Article) {
            binding.apply {
                // Mostrar título
                tvNewsTitle.text = article.title
                
                // Mostrar descripción si está disponible
                tvNewsDescription.text = article.description ?: "Sin descripción disponible"
                
                // Mostrar fuente y fecha
                tvNewsTimestamp.text = "${article.source.name} • ${formatDate(article.publishedAt)}"

                // Click listener
                root.setOnClickListener {
                    Logger.d("Noticia seleccionada: ${article.title}")
                    onNewsClick(article)
                }
            }
        }
        
        /**
         * Formatea la fecha de publikación
         */
        private fun formatDate(publishedAt: String): String {
            // Básico: devuelve solo la fecha sin la hora
            return if (publishedAt.contains("T")) {
                publishedAt.substring(0, 10)
            } else {
                publishedAt
            }
        }
    }

    override fun onCreateViewHolder(parent: ViewGroup, viewType: Int): NewsViewHolder {
        val binding = ItemNewsBinding.inflate(
            LayoutInflater.from(parent.context),
            parent,
            false
        )
        return NewsViewHolder(binding)
    }

    override fun onBindViewHolder(holder: NewsViewHolder, position: Int) {
        holder.bind(newsList[position])
    }

    override fun getItemCount(): Int = newsList.size
}
