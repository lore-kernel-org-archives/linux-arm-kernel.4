Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F043606A685
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 13:50:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=It9o8Kbt;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OP77ZnhT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ImN0TcX6i/lzeOPz2ki6W0L23IqXCCwSdQDiCoKh8/w=; b=It9o8KbtZeoNqs/mCZUwSZTT8J
	zlOYIklAdLykFwI7P+yVheMcVxjuFka+NeHXK8ArEfoYFq0K6Eot/H7AYU0RrDri5DpINVxJ0B7rH
	f/8tx2JALqxth2CocYjNY4PjSh2jvrKn2SYTdx9NvkRucKd+/VHEpyFGqC2kLmhoTVN3nTOAteChC
	oAgdUS+bdMqT2QI+r6qBmhZNNEvBopB1hKT+OsSST8VQlnEZ0hfHShWCbYV9VK0IbGdAAdaonpgKV
	bH2yDpUwmmbD5PwB3SZDeoDM8i7X1yZHia1oos/8DEE34QqMSau9p8ejVli0JzX/PmCqxI4Zlh5h5
	yeOVvnng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTfp-00000000TVt-0Na3;
	Fri, 04 Dec 2026 13:50:05 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTfl-00000000TUO-14kX;
	Fri, 04 Dec 2026 13:50:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id ACFFD43896;
	Fri,  4 Dec 2026 13:50:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F9421F00897;
	Fri,  4 Dec 2026 13:50:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796392200;
	bh=ImN0TcX6i/lzeOPz2ki6W0L23IqXCCwSdQDiCoKh8/w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OP77ZnhTbuRnkrxZAt3945B6E0w1+LbnILaaKhLJFkVt2/im+ep0Fb5e6ss5BWIa5
	 wA0K0/KXWC0kfIC61tA79x9UAl02FHfl4stEScCawz/lzdOWyDUgFlLDXT2UyzyM9t
	 BzlpyVV740e8rwgeml/4Mbc3/EPHvQgJ9Nk7qncCKRN3OB7QEE2OsLiEOZdmFDvvBR
	 Lx27m9ukma5RVeOFd9yZ3Y4+vXDR8P9EH1TraaCvkefEo+wIY5htZ2xefx3B5i6VFf
	 pAKuie23G2QYykBSnf8QdSEhNUAx+MSVgRHQeIF2qPK7hn9AAHXZiHqF56t7AUt9sB
	 SHewZIjlR2WHQ==
Date: Fri, 4 Dec 2026 07:49:58 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Icenowy Zheng <zhengxingda@iscas.ac.cn>
Cc: Han Gao <gaohan@iscas.ac.cn>, linux-kernel@vger.kernel.org,
	Andrzej Hajda <andrzej.hajda@intel.com>,
	dri-devel@lists.freedesktop.org, Robert Foss <rfoss@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	David Airlie <airlied@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	linux-arm-kernel@lists.infradead.org,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	linux-rockchip@lists.infradead.org,
	Maxime Ripard <mripard@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Simona Vetter <simona@ffwll.ch>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Sandy Huang <hjc@rock-chips.com>, Andy Yan <andyshrk@163.com>,
	Jonas Karlman <jonas@kwiboo.se>, Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org, linux-riscv@lists.infradead.org,
	Heiko =?iso-8859-1?Q?St=FCbner?= <heiko@sntech.de>,
	Icneowy Zheng <uwu@icenowy.me>,
	Thomas Zimmermann <tzimmermann@suse.de>
Subject: Re: [PATCH v3 1/2] dt-bindings: display: bridge: document TH1520
 MIPI DSI controller
Message-ID: <179639219814.2771467.17084084710525058323.robh@kernel.org>
References: <20261124-th1520-dw-mipi-dsi-v3-0-ffcf2d87971b@iscas.ac.cn>
 <20261124-th1520-dw-mipi-dsi-v3-1-ffcf2d87971b@iscas.ac.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261124-th1520-dw-mipi-dsi-v3-1-ffcf2d87971b@iscas.ac.cn>
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, 24 Nov 2026 15:56:02 +0800, Icenowy Zheng wrote:
> T-Head TH1520 SoC contains two DesignWare MIPI DSI host controllers.
> 
> Add a binding document for them, referencing the common dw-mipi-dsi
> binding file.
> 
> Signed-off-by: Icenowy Zheng <zhengxingda@iscas.ac.cn>
> ---
>  .../display/bridge/thead,th1520-dw-mipi-dsi.yaml   | 103 +++++++++++++++++++++
>  1 file changed, 103 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>


