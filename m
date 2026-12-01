Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B403606A320
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 09:44:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PWNfNo6T;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R/djg2q+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Npj/TiHdhvzXZfVq3hj3LCEHtfqlSTy6EaSA1NfyM/k=; b=PWNfNo6TXAj34ug1tVLjg+k08i
	s2Hf9zp4sMe/CdKly7it5wo0/ljELwmoHHlgJCXF7tquk1KWOMF3Mjzblt1Af2oLFvvAM+aW1KEbi
	Um+nEZO3hq85Oj8pWTUWRvJlB/Js2ATi8+blxLx9JtIY5sUBdq9MgsB7rP0WCNkoHO0AgzSq1aPnp
	5rDqVVvpp9NVG62tb8PKNOvd71qwTwZHwcowq0eVcIpzMQWAvBo5pkw/YRsv1JUFbmwAIEEDvhISD
	WUktBtpnHYQo/tZDibwVGsyTbQdO5hS8dv7SHyifhKlRRqHR4QF6RVTzA6p8V5rbKt/niButosSIg
	idl7QZsQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKPq-00000007F85-2Cy2;
	Tue, 01 Dec 2026 09:44:50 +0000
Received: from mail-pg1-x52b.google.com ([2607:f8b0:4864:20::52b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKPn-00000007F7X-2pje
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 09:44:49 +0000
Received: by mail-pg1-x52b.google.com with SMTP id 41be03b00d2f7-cdb684859cbso6692346a12.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 01:44:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796118287; x=1796723087; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Npj/TiHdhvzXZfVq3hj3LCEHtfqlSTy6EaSA1NfyM/k=;
        b=R/djg2q+zUoe8aZcOsLwappDLY9ouifNp4DXazCU1DGzs5Bpyw7C2KBwIKrGBq/FmD
         NITLxHhjct+FSkNZ5B0WYT8oCMf6nQ3UXyw0PzZO919FQggI5A0sTinwah+QZq/liefS
         nhLEWmDwoccCVV4HWEZwjAeKKLfRg7p9z3SOUVgt7SedGUfyX1A2R3yPqd5ggNQ+PYiV
         jfKW74XjkW5QAioMSGewS5tlizvsyBz/TGfw9GARAwKgmRESGeEy33gKEN7WIf8VaE3a
         cQLIRUJToQOkgjCYcFnFEcMX+Cr5kH5WA01E/F00avMvqAxn/CUonNBkFFQjs5lBRK53
         hCww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796118287; x=1796723087;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Npj/TiHdhvzXZfVq3hj3LCEHtfqlSTy6EaSA1NfyM/k=;
        b=t2OFs2ic6Fly3ItYbCHk1RoKeZ32iUXz8TYML99zb1HRsdt669VglOdnmUVSb3osZ1
         pQCuc4O21NqF/ygvAYkW/9oWX1c7mCJRneAVq4et9SG5OlTT/8sCYWA6C2RQw/wYAlTt
         vcwEZpyrWfkkFSC00jeS2Nh70GmTReQNiXUE3ihANSXuxCG7P1/vGWio8H4+QJPxngFj
         mMrp2NPb4o5Qk46lUeqeE/TE+JLSTFUX3cQpaYuaHJfGEVQIjEDO+gyLbt0bEl/7uaWe
         xdDw3Ryy07eljCe0yx7+YvNlK+o7qaLd7HZ/EM4qhYyIPJOyhbaLcvdLnv0RxIOkkvLR
         wh7w==
X-Forwarded-Encrypted: i=1; AL+hErFSSToHd9BzD4PlolGTL81d8YyN9VF4bSRVPvuBGeWzXYneZ99F5AP8fRlQuO6aFVa+BpllUfRNEaENu+aJAvA2@lists.infradead.org
X-Gm-Message-State: APuU4Z+8DLoFD/UQ0Q0CgKg3kzHfy+tnhkooWfPJPSwfGDs4Yv9eV1xw
	cE6vdAafdJJkDbityMEkWjyCGyFgNuiGiNbqtL5AcaDrBOBa8+Dhe2mY
X-Gm-Gg: AZFdTZe+u6+YalmYgLPFDCHrwk/75FskBKkwuEQ1nCauiVrDGP/gGxP/AqOKU88JV+K
	9UbvYyW575IzGIuSUbTLeAEp2GcBHoKrJNhnSn7J1lx27HUC3qVLzeXjyDrF2OHAyd/ylU3C/ff
	AdWefyUdXCWl+1uuMDklrW8vRozvsdu799pIM3FR8Dhc1UoS7NRcvYmCx9jgOCmXl1bl03xtClW
	YPepV871Gs+r8+20To5+Jt9YA/ZKvTUZIHUg0tY+xJu/rnGYo0E2TNg+V9+IsCX+d7yE3l2/YJp
	0Jfs8cno5J6F1YG1upjFDtclqaZ2l3pMOszuoCg8MZP1ksM98mjaWEPWQxo/XSPFfGuAkDGFbOi
	NLr+QS0a7W4OgL881iexfoQ1zS44hgFQ5xegmT/JOY5/9Tgtfj01Nj01mYKyQIumrB0yyx+el2n
	hnUT+wSRqQK+OwAaumVB1CmJN0ERdUv7Ybr0l2BY57CeScPkNBafmmsnIaWaKsuYNg/1bJJ0QtA
	G511p8ZiOCrHY2D3V7ibz3ZzFpTK6MDLXbVXQyM3xj1GomqOlpVKgeLpmZVMAtgEVeCJ1p8LR3a
	eVBMR0x/gty9J375m7HLWO/4un9+03xsuFNA+0rvVmUPbfAjOjg+KTfKCIenzq3lC7KmQrgOo/b
	4K7b0K199RNmcFB25jwJzmUJkehwv1x4dZbKIpklG+bxT
X-Received: by 2002:a17:90b:248e:b0:3b5:29e:11a8 with SMTP id 98e67ed59e1d1-3b5029e13e8mr15770222a91.8.1796118286619;
        Tue, 01 Dec 2026 01:44:46 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4afeaaa84sm41309113a91.10.2026.12.01.01.44.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:44:46 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Olivier Moysan <olivier.moysan@foss.st.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v2 0/2] ASoC: stm32: spdifrx: Fix resource handling and startup
Date: Tue,  1 Dec 2026 16:43:41 +0700
Message-ID: <20261201094343.26675-1-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_014447_715310_E4B26969 
X-CRM114-Status: UNSURE (   8.85  )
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: bui duc phuc <phucduc.bui@gmail.com>

Hi all, 

This series improves resource management and error handling in the
STM32 SPDIFRX driver.
It also ensures the clock is enabled before setting the substream
pointer.

Compile-tested only.

Link v1 : 
https://lore.kernel.org/all/20261127092345.12383-1-phucduc.bui@gmail.com/
Changes in v2: 
 - Drop "ASoC: stm32: spdifrx: Fix refcount on sync failure" from 
   the series.
 - Add Olivier's Reviewed-by tag.

Best regards,
Phuc

bui duc phuc (2):
  ASoC: stm32: spdifrx: Use devm helpers and drop remove callback
  ASoC: stm32: spdifrx: Enable clock before setting substream

 sound/soc/stm/stm32_spdifrx.c | 79 ++++++++++-------------------------
 1 file changed, 23 insertions(+), 56 deletions(-)

-- 
2.43.0


