// Initialize the main Swiper (Testimonials)
let mainSwiper = new Swiper(".main-swiper", {
  loop: true,
  slidesPerView: 1,
  autoplay: {
    delay: 3000,
    disableOnInteraction: false
  }
});

// // Initialize the thumbnail Swiper (Author Images)
// let thumbSwiper = new Swiper(".thumb-swiper", {
//   loop: true,
//   slidesPerView: 6,
//   spaceBetween: 10,
//   centeredSlides: true,
//   slideToClickedSlide: true,
//   autoplay:false,
//   wrapperClass: 'sj-thumb-wrapper',
//   slideClass: 'sj-thumb-slide'
// });

// // Link the main Swiper with the thumbnail Swiper
// mainSwiper.controller.control = thumbSwiper;
// thumbSwiper.controller.control = mainSwiper;


(function($){


  $(".sj-single-accordion").first().addClass("active").find(".sj-accordion_content").show();
  $(".sj_accordion_tab").click(function(){
      // Close any already opened accordion
      $(".sj-single-accordion").not($(this).parent()).removeClass("active").find(".sj-accordion_content").slideUp(300);

      // Toggle current accordion
      $(this).parent().toggleClass("active");
      $(this).next(".sj-accordion_content").slideToggle(300);
  });


  const header = document.querySelector('.sj-header-area');
  const heroSection = document.querySelector('.sj-header-area'); 
  
  window.addEventListener('scroll', function() {
      const heroHeight = heroSection.offsetHeight;
      if (window.scrollY > heroHeight) {
          header.classList.add('sticky');
      } else {
          header.classList.remove('sticky');
      }
  });

  $('#sj_header_menu').slicknav({
    label: '',
  });
})(jQuery);


