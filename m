Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72EE2606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 01:28:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MAnLlcBS;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zXAB8kP5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=sV85h4NF+w9jyO83+77EaahiLPoE5Ka5NtfcIu6gFgs=; b=MAnLlcBSrZB6OL
	/LSC/rBreIMRkCwDEedAZ4phTmtQuWA/YpKeR6VutObndLlfh1ltKzIPhZaGSO+PznVkGG7UQTbPm
	gUuVtyjoAR2JI8A4EBsK19OlJi0dqD3vtxL6ZOn+YHLhFxFZKnEd5FahvK2BdizKgchqB7WK2zKJ8
	eGQrbFA6XY1vbGJgquTVO56rsl5gEwXilOOkJCucGfV5/Bfy/qdiOVIo4zL1+jvugO6xICXb25Pks
	akisa2oykD+CsB9bitf80m3cMC8y9SZ8qt9CwnNqPM6HUHeViD2/I7+Iuw+txlwIKww0FeAjIKd4q
	ufm4ISGhebLxJdaluZfA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf5if-00000005YGj-1Q0a;
	Sun, 20 Dec 2026 01:28:13 +0000
Received: from mail-oo1-xc33.google.com ([2607:f8b0:4864:20::c33])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf5hc-00000005XVP-0797
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 01:27:09 +0000
Received: by mail-oo1-xc33.google.com with SMTP id 006d021491bc7-7324cbf4783so61473eaf.2
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 17:27:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797730027; x=1798334827; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sV85h4NF+w9jyO83+77EaahiLPoE5Ka5NtfcIu6gFgs=;
        b=zXAB8kP5YMDzHEdrdark4B+5d7viciMsxSsYw0SzljNpB22+dTmUd9SqiGNz/clczt
         omgMYUzePQoKiA3CRCp3lOWc8fkT9tc2SOkVBcj23KoDzCVDREXj9qbbrEtsLbVv/KPz
         nfvNW9OAH0obMbqQJBpGREk6DBU8qhqlRG7f9vnV0FgY3UTD6UE6jTDMStnB1zWsYfZc
         CT9ZkbZJnK7xdhjSw/ldXJcmPGeGbCFfAozIXHFWLU38NjaPOXoRitdEB4zlKepkTVsp
         PwRjuSVPM+cr3+9RMKpoW2FOFD+NCJg8YFTBduOleraq6qEbsLycwSFf2zdXRGkcGKs2
         YogQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797730027; x=1798334827;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sV85h4NF+w9jyO83+77EaahiLPoE5Ka5NtfcIu6gFgs=;
        b=Wxc/rFY/WlwRBGssUWK+dmkyEjyRcmQ2LaEbE/fmVkq2+l1nObJtDVVjj7oNp4Mk41
         n5wRZUeSTG7w2mZEhNJxZ5F8e9T1YixpPNRfqLgW7IpDylS5JIbgdjp4XABjqYh3VLLg
         DxI3ggUAIFGrgpEHznwhRC54ogUQZr1SvtK/ba1ni9rlVxHr6CtVHDw4YaGqqQlHYmsX
         d9Bu2pU993HgNQqId3YGrUJE6cEru8G8gH0nvRQcd0c+E2KFJhzRZ5MvOxsSigH0XbkF
         spIy6vfNNci5G7pSWaIhRXKY+wPuS5n+UpK39ngiqAf1OtdX8wgN0CsUBCJbsc09WnbI
         XZ0g==
X-Forwarded-Encrypted: i=1; AL+hErF5naqkIOAtxz2Pv6pWVBiAf8J6uF3w3Aiu4L7vZKSv6CtBo974yMBCG91Hbqq1zsZdM34/JGlSoIdr09/HxRS8@lists.infradead.org
X-Gm-Message-State: AB4q+uFqd5YrVJ5VXSicU6isdeGjOyLjGLAJtV2wyBVC24djisaUXi9h
	iT+JasRT70cTuA4cpMGMSgvczE4b/15HZQvrgGWpjuRJj3fe5C9RAGz3
X-Gm-Gg: AZFdTZf1uANtlrAowWFL6T1Y+HS5PuRG7sVPW/ZTyX5zlpwLOZG7sT+7WBqMfmziXfs
	Hwuf36O9jkEAb0IQNnk8hC4l0i/wcH8viPBqMXbePvx+YlMeLGlghZ8pQMf/03MfvOY9CIV64Gu
	5q+WuZtRMd0QkHCnaxvjYChQp5I+1paE/md/4ELt6hlg+kbbgCg96KR68tj7jPhzJB1yRjCMhjK
	W7I/1Auely/N3ln7Alx9AmDgKClykXipJuLWntYatRd4UwtEdPF0F9AMWqowLM3kxSb1Beg1LLo
	bGq4axH5OjPrqE4zuN7WP4QOasNaiRj0MUOIoZB3+zxbMdurZ7UC61hLMdYwfgEs0MP/NVoj79K
	ICh3srqOVenYCLzIt99PIfHOl+hTk11hDZg7MZ+ty3hYB0lceyVXBpRAOE6dBDDY0J5lZf+r8kk
	eKD/53p6zEl6MzAV5OnqG4cbYPBIz7iB++uZKBze3QbILX9bfROqPw7smyyH9atPQLqaIF+xmnA
	dRkvKvf4guTE3uC929ILt6NGKxDDpdktN+e7QmeYk3ePs1y66IcL093gNWB7mSb1ZNxWGojJg/H
	2zB2+c0Dz9CFB0mAM4NXigO1zTf2+/LYHz5exR/MKRXZxy1AmOagPauIV/Ivfd/mUCoJ8tYd1ay
	RDbVHB75p2pouS4dRnbwOi5qlVS3HwnZVQqm2L40F94Gxua33k+8tJwXaUJ37jYMvKD2D4NguzS
	gM3WSzRGx2n2zbehmGE0bhDrIXWQnUOUmCT8Jur1fSP9C2NDHqMPzvXsEvHUPo1/UM5aOf7bpRM
	RW2
X-Received: by 2002:a05:6820:a64b:20b0:729:a3d3:96cf with SMTP id 006d021491bc7-72eccb2890emr1445576eaf.62.1797730026975;
        Sat, 19 Dec 2026 17:27:06 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd86sm2632007eaf.3.2026.12.19.17.27.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:27:06 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 18:26:20 -0700
Subject: [PATCH v6 11/16] dmaengine: virt-dma: share the DMAengine
 synchronization callback
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-11-46216713522a@gmail.com>
References: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-0-46216713522a@gmail.com>
In-Reply-To: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-0-46216713522a@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Arnd Bergmann <arnd@arndb.de>, 
 Maxime Ripard <mripard@kernel.org>, Jens Kuske <jenskuske@gmail.com>, 
 Robert Jarzmik <robert.jarzmik@free.fr>
Cc: Hongling Zeng <zenghongling@kylinos.cn>, 
 Chengfeng Ye <cyeaa@connect.ust.hk>, 
 Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>, 
 dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, Frank Li <Frank.li@oss.nxp.com>, 
 Frank Li <Frank.Li@nxp.com>, Andy Shevchenko <andriy.shevchenko@intel.com>, 
 Amelie Delaunay <amelie.delaunay@foss.st.com>, 
 Keguang Zhang <keguang.zhang@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_172708_248995_AA9FBF27 
X-CRM114-Status: UNSURE (   9.82  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Several virt-dma drivers implement device_synchronize with a wrapper that
only converts the DMA channel and calls vchan_synchronize(). Provide
vchan_dma_synchronize() with the DMAengine callback signature so these
drivers can assign it directly.

Use it in the next patch to wait for sun6i callbacks after stopping the
channel and preventing further completions.

Suggested-by: Frank Li <Frank.li@oss.nxp.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com> # hsu, idma64, virt-dma
Reviewed-by: Amelie Delaunay <amelie.delaunay@foss.st.com> # stm32, virt-dma
Reviewed-by: Keguang Zhang <keguang.zhang@gmail.com> # loongson1, virt-dma
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/virt-dma.h | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/drivers/dma/virt-dma.h b/drivers/dma/virt-dma.h
index abf2ae737c30..6329c58f285a 100644
--- a/drivers/dma/virt-dma.h
+++ b/drivers/dma/virt-dma.h
@@ -250,4 +250,19 @@ static inline void vchan_synchronize(struct virt_dma_chan *vc)
 	vchan_dma_desc_free_list(vc, &head);
 }
 
+/**
+ * vchan_dma_synchronize - DMAengine callback to synchronize a virtual channel
+ * @chan: DMA channel to synchronize
+ *
+ * Use as device_synchronize when device_terminate_all has stopped the channel
+ * and prevented new callbacks from being scheduled. This waits for callbacks
+ * and frees terminated descriptors through vchan_synchronize().
+ *
+ * Context: non-atomic context, with no locks held that callbacks need.
+ */
+static inline void vchan_dma_synchronize(struct dma_chan *chan)
+{
+	vchan_synchronize(to_virt_chan(chan));
+}
+
 #endif

-- 
2.53.0


