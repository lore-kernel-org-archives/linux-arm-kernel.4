Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2831F606A321
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 12:00:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EA7PWVGg;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NhP1LpCg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=qyfBZoS2vm85dDWeMaGUeSM/01u5F4V83d7gDiCitZk=; b=EA7PWVGg5lfxJVqxEH7LqEPaDO
	e9MNSnsuVHhUTga1XUjuvPIa8o/PGK1YG96JMUkqA5BoUg3uLtwkJ6VtxX5vqGBxoabANYmFoM8Zp
	jmQRiGz/93XbCL5sMnOQtjExADqIaGLdPoV6HWbudiGTudEKvJnxQoiWbWlKEihmVJcUMqSWLBeK3
	bthWiVbuFVrPXGPOCoHP+k2zlnGkS90EW3vS1IVPJTG1a65aEnjkuigACHX7+S1XDYOB3far1F59T
	VIVKeihTs8jfbvFynTkWw13dTMJGS+acq2wGev1hf6QfKE7rBsHVbOsBGbMlkbaMJXngX5sHl9JVE
	KgKuq+6w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRCP-0000000AOTW-0KnB;
	Tue, 15 Dec 2026 12:00:05 +0000
Received: from mail-pj1-x1030.google.com ([2607:f8b0:4864:20::1030])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRCL-0000000AOSj-3qin
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 12:00:04 +0000
Received: by mail-pj1-x1030.google.com with SMTP id 98e67ed59e1d1-3b532f8a51eso337828a91.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 04:00:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797336001; x=1797940801; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qyfBZoS2vm85dDWeMaGUeSM/01u5F4V83d7gDiCitZk=;
        b=NhP1LpCgnOMmxrpESTV0kfGlbFyXf4VVe8TvcUutEZjdioTXHuIgjGGf8TVSbb6nMS
         Z5STUP6kjLYIkCkPcZTb+sRLuT9ej2+WbqV6z4Bpbqh1XIaVZaX1tQEmNZoPJXVmNIcH
         3+MgJNqe+B09L6/UtpXGGmLt8KJolEFx9pI5OU47MqUH9BfTa5yvZ542B3gT9dNdQiUE
         CSq+1lXgx96jVuaCi7kBbnyBndmZZXWc8axgWL/fsfzFkF7inpKD+PbxjK8KB4plH5tE
         CpqP1EvWAtHzZ7j943FGVQsbEM0DUKyEApmFM982uCUzpph9tHtAwo8MUN+gu0aQCZ14
         ELfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336001; x=1797940801;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qyfBZoS2vm85dDWeMaGUeSM/01u5F4V83d7gDiCitZk=;
        b=yx9ZXPb0m+CVkP5hgCO7BxjJHGzfJulr6KBnl16Ei3r8fYSY8vctnTQ3uAlMUpnHGA
         wOsOyFkeua9Y4n+pEXv95wmJNRhCR0M+zx7RROeadWEcBxXcq+T/sQwnQDrkOYyB0URm
         7W0+fFvorotf8DJghH8U/vh6n2duJsUw1t1Piefpy2VCI0XNUtj9EB5Toei03Co5JiHo
         elKyT1siH/Syng9osO/ISz3/VlM0ipm/fuw/LULTYB9pnwgc26FY6c0ODOBZ9lLtqDzr
         qcGU2iU+cwDpOgJ0sz92psZAq9gC7Oyr5Mjr2aiFgFv7a2HM3bAdOSREbEbrW6eTKJ4v
         XipA==
X-Forwarded-Encrypted: i=1; AL+hErH1EiU7RYgi0xr9zTXh7rhXdS+g+Oxhil3ZXkIlPBr0E+H5fOc4NnEVKHw/Zsv1POQ+NiM8Dn04N9ZlmIbZfoNG@lists.infradead.org
X-Gm-Message-State: AB4q+uFESEwPkvAFYmNHpNF2CrhDKOU2Z5PCvvLdgW/khuJVjqohC19W
	LeeWVM7OxhvQB8xm5u+YkF7ul82feWSkZQc5Pk6kWUstQ4l4bKju80oS
X-Gm-Gg: AZFdTZc7qzqGdzh3QfBByKtRYWo+4wan3PxtlbPYK9pigGwAgoTKmGxroMwH6qc+bn8
	WBrSY0kgZzv06mB3o3pJkup9v2iR/4UF93kWlFb25iESIlIoFGRfs0bLthm2hXWCtKg9zWuujbU
	DHDVcYDkJXXwnt1KF8idaimTrW/hvvhD98jr/w8c9vB0ReCv9URjk5K02akRqwBL16SU9Mek3PR
	NM3lfMhflOjC8dLMXRClzI5wnVUbfECLopjD+zzv80LPiZkIasj/e68RXPoLMGAo0sq6U50KJ/9
	mVaKQUETGrRDebBV5JqmcBsk1WB3znTetS8S/zT8Lj30JPT4wG14WV3L1EahZf6yLmk+GWnQ359
	1pw5JMKMSUZRkwKx0PMIMANfnP0yw7/139SsTiknpntJ5P+mayA7uEF5ydeEAOc0dP/8FUBqkhN
	+fXyI5vckDbn46qF/MMIUwwLk7R5jVWMnB1iXij1a2esGdjTqPpw8g3Bufa2nNhLB0B52NDoPES
	5fEIgaV4gVmImQ077ItJNlk7RH/IFskz8L7tshoQxlQMZ01oXdSLAJ6ZznvO2K7dIApo5NLu/PT
	jjlDYlFXO9ZmDEIYGcWbb1DVfZDXe96Xrz6BGgJhzBZfaP4UF8ETymcXG5/QUD6vlw357xIjgir
	wOzZbCIENa9ezaErVReC4x84U+UXYeJPKzFZ4GRR6fD0qVICQxS6sf15/nYecwaGjXQ==
X-Received: by 2002:a17:90b:4a12:b0:3b3:ab75:c94f with SMTP id 98e67ed59e1d1-3b8ea024748mr7938228a91.31.1797336000401;
        Tue, 15 Dec 2026 04:00:00 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a293cbsm17117205ad.16.2026.12.15.03.59.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:59:59 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-rockchip@lists.infradead.org
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v2 0/3] ASoC: rockchip: rockchip_sai: Runtime PM and IRQ probe cleanups
Date: Tue, 15 Dec 2026 18:59:42 +0700
Message-ID: <20261215115945.207942-1-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_040001_985493_ADD4BAFB 
X-CRM114-Status: UNSURE (   9.46  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: bui duc phuc <phucduc.bui@gmail.com>

Hi all, 

This series cleans up runtime PM and IRQ handling in rockchip_sai and has
been tested on a Rockchip RK3576 ArmSoM Sige5 board:
 - Acquire a runtime PM reference in the IRQ handler while the device is 
   active.
 - Enable runtime PM earlier in probe and use a devm action for suspend 
   cleanup.
 - Propagate negative error codes other than -ENXIO from 
   platform_get_irq_optional().

Link v1: 
https://lore.kernel.org/all/20261214112640.532744-1-phucduc.bui@gmail.com/

Changes since v1:
 - Add a Fixes tag as suggested by Sashiko.
 - Restore the pm_runtime_use_autosuspend() call.
 - Disable FSYNC detection in the shutdown callback.
 - Remove my own Tested-by tag.

Best regards, 
Phuc

bui duc phuc (3):
  ASoC: rockchip: rockchip_sai: Hold a runtime PM reference in IRQ
    handlers
  ASoC: rockchip: rockchip_sai: Enable runtime PM earlier in probe
  ASoC: rockchip: rockchip_sai: Propagate optional IRQ lookup errors

 sound/soc/rockchip/rockchip_sai.c | 127 +++++++++++++++---------------
 1 file changed, 64 insertions(+), 63 deletions(-)

-- 
2.43.0


