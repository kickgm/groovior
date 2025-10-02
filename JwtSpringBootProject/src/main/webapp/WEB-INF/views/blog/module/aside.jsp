<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<aside class="left-sidebar with-vertical">
	<div>
		<div class="brand-logo d-flex align-items-center justify-content-between">
			<a href="../main/index.html" class="text-nowrap logo-img"> 
				<img src="${pageContext.request.contextPath }/resources/blog/assets/images/logos/dark-logo.svg" class="dark-logo" alt="Logo-Dark" />
			</a>
		</div>

		<nav class="sidebar-nav scroll-sidebar" data-simplebar>
			<ul id="sidebarnav">
				<li class="nav-small-cap">
					<i class="ti ti-dots nav-small-cap-icon fs-4"></i> 
					<span class="hide-menu">Home</span>
				</li>
				<li class="sidebar-item">
					<a class="sidebar-link" href="" aria-expanded="false"> 
						<span> 
							<i class="ti ti-aperture"></i>
						</span> 
						<span class="hide-menu">Blog</span>
					</a>
				</li>
				<li class="sidebar-item">
					<a class="sidebar-link" href="" aria-expanded="false"> 
						<span> 
							<i class="ti ti-aperture"></i>
						</span> 
						<span class="hide-menu">Notice</span>
					</a>
				</li>
			</ul>
		</nav>
	</div>
</aside>