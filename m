Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AE32606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 00:17:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=k1Mch8fx;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HTxLUwPn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:In-Reply-To:References:Message-Id:MIME-Version:Subject:
	Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=WyPBH39w6RN6jYOX4cg5sNV99GF9zvlSPyViJFleuJA=; b=k1Mch8fx9I44r9
	5pFQqUpVlTj9qD6HGu97qAYX97DHt1jR2fbN7HDOnfvHrBIspEEggeIx1vgoQS2sLhq99OZWFCR2E
	KjXh+i5RnUJQHqFZMalE0qpLpXaDuOLkM6MikeEFcC89bhxHK5j+thGYiM1TpbP1zhiY9M8ruswvZ
	bwA+lUYvytHXKqibWoiVnJvDWBvImBC7pd83JPPULWskUb9R9HEgegoyNfbgUVSj2GitK8vw4aTR8
	m6UeT3BTVH5ucsq061unsJRbf7QOTkRpu/mmZ4ZVGYV34JACeHWOgIlsenPTIcVn2LNf9evuGTE9X
	6k7/NmVuoLX1DK9QTimQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdchY-0000000BvDi-32tD;
	Wed, 16 Dec 2026 00:17:00 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdchI-0000000Buxb-3dE1
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 00:16:46 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797380204;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WyPBH39w6RN6jYOX4cg5sNV99GF9zvlSPyViJFleuJA=;
	b=HTxLUwPnpeamLttBQ/13LbwoDkrIq1971Wu7dRaxKFlxeOnEb7intdQVPHrf5rbl3fabBK
	7M8BDz47zAbNNE78bMB4KuEwt4602LnYxKrSiXDRs4/+mSpXkrghsh1QZ/nrPnbXY+iNrs
	vd0+jyzeClM+uDDcnGbBaGvporNQlKc=
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-500-XQwzzv9jPiq83QKMivoblQ-1; Wed, 16 Dec 2026 00:16:42 +0000
X-MC-Unique: XQwzzv9jPiq83QKMivoblQ-1
X-Mimecast-MFC-AGG-ID: XQwzzv9jPiq83QKMivoblQ_1797380201
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-375bac6bd21so1399622eec.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 16:16:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797380201; x=1797985001;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WyPBH39w6RN6jYOX4cg5sNV99GF9zvlSPyViJFleuJA=;
        b=vVZncBjYI3Gob+3tIm3QY4Fs91XGy8wItwyONiCecWtF8BaFt33HejOoBUS+nZpP7q
         IKnYl0lTaaplEz/Yk95Epy0grAc15Xf/ZcozYeJe9Dxic7zdsz8E/fNl5rGInIWnZ/Yg
         ajyN5q9/aPWDwfYjKenU7fZX5ky+6snTnXo6MXN55gZaxgz3GDKSanSpk8hnQd2Mh1G7
         79pE/zU0imXM0OBBxcC0/RWQlqMGL2ibms60MYbyGxkJ4MMT34Ab0K41oVoynE8XPphU
         vzaWkvoBzgoRDVq5OzmKpSAYWxBVVdpFLl1376U8uUpkFgpaTVQwi/OHwpaBnVLbrOUb
         Grow==
X-Gm-Message-State: AB4q+uHSOwdW2W3qR2R9tX/ouofLiHXgS5KMfCTHw1ywq3w2WmuX1vVj
	oK0cwmuxYLuhSgKjoNLfHlCExZMaGmfsZrsgpXa0f502UwO5+OsHdBZdZAqAyCLSNenTNyDJ4uU
	IRjggdjwj8ASqNHl8r5VsJV34PhDMWNU6CSd+t6eCJlTLXSNmzksYvmo4URxlBJB2hGyr3RO0TA
	ne
X-Gm-Gg: AZFdTZe8xcZ3q8N3+qP0TFrnTYcMb8rYPnze1AtA28rjrdT+i2VgPPx0ps5+YImANyo
	lu7IgeHouezkg88+VUKWXknPvSSkuxLS2AE3o/uNLlB/w6qcB6f8LPssYqsBngyLaiZdgjgMHqB
	WQGvav+elNXPvA0RmeuRxhtCIq2BD8hv3W667uxCqbPs5OFiKFCo/o06nQbPdIhhHRpin3bC+EJ
	25Y82NiPz8NbQnvg6tb+fJRTOpF4kkWHyyjWu8AWIokHCZ9fspjmo6ZiIniicaxy/d4LAU9+YDh
	W7bA8SHeGzf4NvhOBbme/1efce+6G17vsBeHc2za92D1cVeYFGnIhcO5teOf1JGSz0veTxYOcIz
	IG/ZLH9zOB4OJN7Wh/be7QOdgHgTVb6anJQDTy9IXuDM6S9hLtECrDZWOVR8VDpWu/SZeb53YsS
	0VABeUNUz/6T9R36E/sc+8I4ISogY=
X-Received: by 2002:a05:7301:1689:b0:381:5fe2:a079 with SMTP id 5a478bee46e88-38a578f5068mr448678eec.1.1797380201096;
        Tue, 15 Dec 2026 16:16:41 -0800 (PST)
X-Received: by 2002:a05:7301:1689:b0:381:5fe2:a079 with SMTP id 5a478bee46e88-38a578f5068mr448611eec.1.1797380200425;
        Tue, 15 Dec 2026 16:16:40 -0800 (PST)
Received: from bmasney-x1.rmtuswv.csb ([69.43.42.202])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cdbf8sm7884798eec.6.2026.12.15.16.16.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:16:39 -0800 (PST)
From: Brian Masney <bmasney@redhat.com>
Date: Tue, 15 Dec 2026 19:15:59 -0500
Subject: [PATCH v2 3/3] dmaengine: fsldma: convert to
 subsys_platform_driver()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261215-dmaengine-subsys-v2-3-3b1313a6c2cd@redhat.com>
References: <20261215-dmaengine-subsys-v2-0-3b1313a6c2cd@redhat.com>
In-Reply-To: <20261215-dmaengine-subsys-v2-0-3b1313a6c2cd@redhat.com>
To: Ludovic Desroches <ludovic.desroches@microchip.com>, 
 Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Paul Cercueil <paul@crapouillou.net>, Viresh Kumar <vireshk@kernel.org>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Andreas_F=C3=A4rber?= <afaerber@suse.de>, 
 Manivannan Sadhasivam <mani@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
 Samuel Holland <samuel.holland@sifive.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Linus Walleij <linusw@kernel.org>, 
 Zhang Wei <zw@zh-kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, dmaengine@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-mips@vger.kernel.org, 
 imx@lists.linux.dev, linux-actions@lists.infradead.org, 
 linux-riscv@lists.infradead.org, linuxppc-dev@lists.ozlabs.org, 
 Brian Masney <bmasney@redhat.com>, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.17-dev-7ca47
X-Developer-Signature: v=1; a=openpgp-sha256; l=1269; i=bmasney@redhat.com;
 s=20250903; h=from:subject:message-id;
 bh=4Tmbu8lGeQaZL/DXr9wvzNR0+qaGHWPJMjK4TlBKq70=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLIVb4QG5r66VrA5f96L1WGf/Z6sk9E6U//xR8Syp5Hfp
 2/gWFNW0lHKwiDGxSArpsiyJNeoICJ1le29O5osMHNYmUCGMHBxCsBELt1m+Gdr3rh2BVfQyl+Z
 JxtP/OW6G6+itnFD7H5jmfiSswVed7YwMsyze5x917hou7f5i7erNnU13fY/v3DS0WWhT3dMVfy
 b+JIRAA==
X-Developer-Key: i=bmasney@redhat.com; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: AMBZc8mXuD1IGLgpPn9YW7pPpZjqzCHj1zaEQN1uXak_1797380201
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_161645_067205_8F5950AA 
X-CRM114-Status: GOOD (  11.96  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reduce boilerplate code in this driver and convert it over to use
the macro subsys_platform_driver().

Note that this driver previously displayed a log message during init
time, and this change drops that message.

Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Brian Masney <bmasney@redhat.com>
---
 drivers/dma/fsldma.c | 14 +-------------
 1 file changed, 1 insertion(+), 13 deletions(-)

diff --git a/drivers/dma/fsldma.c b/drivers/dma/fsldma.c
index 99a878ed1444..fd3dca7616a8 100644
--- a/drivers/dma/fsldma.c
+++ b/drivers/dma/fsldma.c
@@ -1431,19 +1431,7 @@ static struct platform_driver fsldma_of_driver = {
 /* Module Init / Exit                                                         */
 /*----------------------------------------------------------------------------*/
 
-static __init int fsldma_init(void)
-{
-	pr_info("Freescale Elo series DMA driver\n");
-	return platform_driver_register(&fsldma_of_driver);
-}
-
-static void __exit fsldma_exit(void)
-{
-	platform_driver_unregister(&fsldma_of_driver);
-}
-
-subsys_initcall(fsldma_init);
-module_exit(fsldma_exit);
+subsys_platform_driver(fsldma_of_driver);
 
 MODULE_DESCRIPTION("Freescale Elo series DMA driver");
 MODULE_LICENSE("GPL");

-- 
2.56.1


