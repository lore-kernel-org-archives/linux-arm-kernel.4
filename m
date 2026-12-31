Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64E68606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 21:47:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RCqma1za;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U06fDfOx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Ak6DNbhhTrK+dbsS0lOaLSpPvmmCf2Cdelt2dTygRfg=; b=RCqma1zaRD90uE
	Mtb3ESqgaELHCHfDQdmDxc2omv7wP+NdqibV6UK7RbASnJdGKlV0rjkUEoR8RRbZi3aWo5TnuciWW
	yzJG3a0uwLiOqMaLk2XgDQKqboiC8nZlnya9ZDGRyDQYzbzQnHaeh8SeHzjiOFfpjg6ct/+uoNhuI
	VfVG7MezVSWwUy79nclLR38pKyZj9NnnSMbAtB+XE+ivTVFOlM+QGp4n2VNk0225j0tTPQxV/AvI5
	1cZrH4BjBV6kuQQvafShw3GlKQX2Mr4bIMD9YHJBcdeBnSPLjoqLFAkb3Yrbx6XUU7wgVisKw5GLv
	mY5eGpgT/eDKiqtUyaqw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjNz4-00000000ZTk-0xHW;
	Thu, 31 Dec 2026 21:46:54 +0000
Received: from mail-dy1-x132f.google.com ([2607:f8b0:4864:20::132f])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjNz1-00000000ZTP-38oq
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 21:46:53 +0000
Received: by mail-dy1-x132f.google.com with SMTP id 5a478bee46e88-387486ad5abso15981125eec.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 31 Dec 2026 13:46:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798753611; x=1799358411; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ak6DNbhhTrK+dbsS0lOaLSpPvmmCf2Cdelt2dTygRfg=;
        b=U06fDfOxMJ4CEtZkC3P1lrFfPXx1sbLWQmgn6Q/x5rG59Sf68JtQJ3XmHBh5uUxZcA
         zJJcrtO3b6avvLjibt9Hv3PaG7JxqRaE3Lo+RGd32HjO9qzaQqzw8AVGicuuaQFLaJub
         AQ8b97+hsm0SvojeqUzW5OUYVKrfWdVwjz0VXLjIde5wpLv/POkX45ENG5FCDzv5e+Ll
         EkT3XS3xDBJj9FIvhZXF4j1ornLlOIJSitwVAYI4fjDI1j7pYKcKnEtQT8XyBEkii7Yw
         B+Rr/N4gx/q9QsfKodnSSQELZoprT6CadeoAwnrATXc1g/8Y3pZvOh2wc3HfDyWj5tLO
         k+sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798753611; x=1799358411;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ak6DNbhhTrK+dbsS0lOaLSpPvmmCf2Cdelt2dTygRfg=;
        b=G31VPCn2QkV1ZzVgF37xPUGzp1l3/keTaennqDsUMbOh8izv5T22vQskLjeHVgQSRz
         R9LLYdOxVfoITg3npqcW1jxPXR+SlF8pEBZqFn6BQBqlTlBWFY6yZc39G3Ajd+4poeSP
         IZlhGMFqLcO9caMpOAS6lhxBuJBBTFs5srExXKmIbWAzG1gZpwaD6KrTF//PBhaxbKR+
         TqQbgV1WKQthPPmhzV0Ggn+05M2ZYDz1JQDet5mRcbGnvH3XXfXRyJy04c76inZDyUEL
         bFc6YOZUanyefK7tTtSCLWc2yl94e7symDYegSiqyMOcjpaapM7GLRzcoR0KEVZF/i+R
         XoTA==
X-Forwarded-Encrypted: i=1; AL+hErFaJzIF+vLTAzrXAQyXisXqwWikiZF6bf1DsPdMMKIdMCBLA/HKI2Ccg9PVMhkBGhC5cE2AlobxEKDpvkQC/yHZ@lists.infradead.org
X-Gm-Message-State: AB4q+uF76/DClfZjLrLc/SlMFbOfVl8BvYARKGQOIjepmSfShnGmAqMf
	J2iReNguyiluDjzTt+DvjPUBUIwBqq2hmt92bLji5ND6zIYkdYa6Bmgv
X-Gm-Gg: AZFdTZfyuh9THW63FhxE3RjQzDWCbuOBxtjyQDJdONDJJr+d0FOZ16X3KZZsF13SNAF
	DVKSTNIDltNY9cofH0gcz+F847IPXCiDIiDGHwi7/aU1uj/gfm35Dv6S2FpngV5ZQ7CvcT5k69W
	Z5z2+70rOvoq1BIv/Roo29woMDuTq8oXu+U5nPC2l24E0Fl/BIV6+qJ0yj7Bb4Y+EQ8Y8TUG3iK
	XBvWkHmJhm/f0j9q9TyUPU8fdC10DzKdCKccIH7nqS/zGBBYNgcx4Vw4C1Mg8xfzyLvzRthrbi7
	3pU0fZhrcweAJltVxvGqfYQVhpEghiHaNkAmdPhDhuLYpDazX6h2B4OZjmx0as2Ns4g/AP961ye
	Rl2LLZIA12BLZ6RT//8OSNy9UfdRqcc2XT5+/bdnCcUWzry2I9NWEkHIM8ra9/kCwTsVbBsE6NO
	IpiLED+MFEF7qIHPoRulhDkm+8wDa+ML+bvkB7/yUvbM/CHSH5mMtUrUX22QI9qtFJXanxX1DeN
	IOH3FqK7OdZ3pQyppttKUCOrw+zZUjLWMjLw4W7qHGorTzE2XO3Hp+znp4d1Y5Y4Mf3cVtKg2H9
	f6BXAh5se5P+pQpypxvu3kJXWOQ96MYm0wQ=
X-Received: by 2002:a05:7301:6448:b0:376:b957:bfb with SMTP id 5a478bee46e88-38b277e8cacmr45612362eec.17.1798753610565;
        Thu, 31 Dec 2026 13:46:50 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d075e9350sm78443785eec.23.2026.12.31.13.46.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 13:46:50 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Inki Dae <inki.dae@samsung.com>,
	Seung-Woo Kim <sw0312.kim@samsung.com>,
	Kyungmin Park <kyungmin.park@samsung.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>
Cc: Alim Akhtar <alim.akhtar@samsung.com>,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org
Subject: Re: [PATCH] drm/exynos: fix G2D teardown after component master removal
Date: Fri,  1 Jan 2027 05:46:43 +0800
Message-ID: <20261231214643.3341823-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261231202931.3226161-1-0xbeac@gmail.com>
References: <20261231202931.3226161-1-0xbeac@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_134651_789025_0F69BD64 
X-CRM114-Status: UNSURE (   5.75  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Please drop this patch. As noted in review, moving DMA unregistration
and cmdlist/runqueue teardown breaks component rebind and introduces
ordering bugs that need a separate rework.

Sorry for the noise.

Regards,
Yuansheng

