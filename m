Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75B47606A338
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 17:41:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LebgAH0R;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LX/Ju1Z7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=99CMwpHO0BVQYz25xLWvXp3oCNhdg15D7K2JOfLwzvc=; b=LebgAH0R+ThVV+MBIGMqd10Rc/
	3AGxFsZ2e/pTY1WfmWL1wMH7sL6fC+OyYiW1fhmj2tvUesutxXks3i7JnuWv3bhgYcwNAjJMk3pac
	vUtAa3xD5dojUKlc0+s5fcgQ4LMZcwmuvsoBY1gs/IPsHlkHZ3GjyisRUBGITBFrMEEp8p1L/hRJH
	kOlbepqt0OCD7zjTR6pN31mrUC8/O5BIJEezfX3dwiUX5LwC2vS+vqD+3NIUc/IK9PW1fYmZrgEDv
	U2THrVPAyRymF1fkhxzg36/jVhCJTGy9AOjRrDpFLu0TW3YAoFtSl7V+ndFmwx0wSGnxwB0WwJPgQ
	M9z9UHtQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xazBT-00000009qxO-3yIz;
	Tue, 08 Dec 2026 17:41:02 +0000
Received: from mail-pl1-x62c.google.com ([2607:f8b0:4864:20::62c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xazBQ-00000009qv4-1CBA
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 17:40:58 +0000
Received: by mail-pl1-x62c.google.com with SMTP id d9443c01a7336-2f0213202fdso578195ad.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 09:40:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796751650; x=1797356450; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=99CMwpHO0BVQYz25xLWvXp3oCNhdg15D7K2JOfLwzvc=;
        b=LX/Ju1Z7oBigfT3aLkhYIpuSpx1GKirYa92lhh/imwWW5GK0QbmOcCFB8bIz83wHDD
         2X5N5T8AKKT8d9Y1Wdl/DjG/TimI16a5QglqagvIXqFGdS0aV4WcfiKE3ZOg0yoR/G5N
         bvsB6YNRmrsjKiJlCP2zXK2mbqWdvAZpxfkGyFKLqsiSEgo162bwpFab8/4I5aXHMfqV
         HFGeohFtWxTJfgt+WEywk/5Ow/AOSVGH/jM2x5wThtrBGVT80xZEqUcR7e5NXTWrcM0b
         HG/jYo2D0pV0rD2kQL71hRMhp1AUAgGOniHC+HGEeIgcHWso5kwG/bucANmiMSKj0xA+
         d4oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751650; x=1797356450;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=99CMwpHO0BVQYz25xLWvXp3oCNhdg15D7K2JOfLwzvc=;
        b=xtY+86vwhDvUS2nNi9IRLds1JKni2fkrRpWCz3OXsmDzvKyUzMzZ0yoHlTlk3fXZTh
         s7caYj1CfnG9KToZYt02BCtwN9gSm6YOLre8E1cgFX2N/AU31eN+6JV7c98VVDx6i3u9
         YCJwnCLPaAQjrkpXfSBoogyAja/x8b8X9RBw7xeHUPYOPsEZid7E2OnAes3smJrmUJ5j
         KjjnqBjIgzt4jHO3MmCngpX5iXDpumJYrUlJoBFbCmhfTK/6GCHmBdpe1HV8jH1+jgPX
         LkW3+lnOhFOkY297mUMjdldjroU9AmQMQ47rYollkF0PCYRwA67zza66gVn+b5njvecu
         vJ7g==
X-Forwarded-Encrypted: i=1; AL+hErGN8bRUmtib+4hZS6OnnNzUuRJXbMRvCBFbnSJRmCWt55JxbCAfyxn5SQKgEjUMeHPTqr+K3pEro2zZpmTMsmMI@lists.infradead.org
X-Gm-Message-State: AB4q+uEvF27wO+0j+U7k6f7Dj67lfXbCAfxWJz6FoZdOLidIpEdJQWTp
	50+AsHg9JO11LcHdx5esF7Dh5+vU1ayIBa8KY5sWjebi577aoWsvZoB2YyDD
X-Gm-Gg: AZFdTZeFj1y+hpzYhO/2ZOFPRAvjvxZnIK28JiVGpc0yIpGn1ctlytEgNatqSokKUKV
	GPRouqKu4jgb2QS21JgN1E2nEa+SRu1r0lyr62yHegXKyZPCvJlKs+r75EdAxNIoszt+nHgEh4g
	st9FwAkUpxk4TML1X9H5LNH3OdlkcN+T/nF/gJgmXXcF2nBYxuFxGl01aFvSS4p0M4SzMAIrmwm
	KCAWYpAyF0heny1c5PhdzcnO9hUTe9l50K+lNl3yjLfhA/WuPr+dMpCF67x9AP2Fdi4mwQ867/a
	Slgv9iTep3ek3LfmWiKs168d9e8xtM79fSZ48o9hXLWFcpjgGwrdBCCsRsvIse3wGd73IFp25CJ
	ZY69jRYmTSl/ZNtJ2MkdoYwes8QwGOPBG3kIUbNVs65K2tkJwdHbvYqQk5ZQSAk7ekuxn/szqR9
	sn90ziyAHrwIItyJPv0uAfhQmaR++KoBTHjApnT+WZ0kiI1JS+8NYtlWEsT6cUr/Q29rSww4LPB
	/08Mv/zSKBuGBGn7ydldAnCDOLXWaMpPpIDsSL4jexqcRUieOVF7CRdoY0CRXS2jEuqr4Hl8+N1
	hammI1iPYt71J7Nq5u/gkOBy075sBjmAlkprhp1c++r5CSsdBb5Ege3NfPvHPtf2sQQQ
X-Received: by 2002:a17:903:2391:b0:2db:3b35:1ac6 with SMTP id d9443c01a7336-2f1b9ec745amr152372835ad.5.1796751649755;
        Tue, 08 Dec 2026 09:40:49 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:b5bd:c7a6:ab1c:a204])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b79904d6sm70903155ad.76.2026.12.08.09.40.45
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 09:40:49 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Sean Wang <sean.wang@mediatek.com>,
	Vinod Koul <vkoul@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Frank Li <Frank.Li@kernel.org>,
	dmaengine@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] dmaengine: Fix channel unregistration in three DMA drivers
Date: Wed,  9 Dec 2026 01:40:44 +0800
Message-ID: <20261209.dma.179674684729.76181.9303558247913646915.0@gmail.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_094057_031198_CD8DDF23 
X-CRM114-Status: UNSURE (   7.27  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The DMA core unregisters channel devices by walking the channel list.
These three drivers remove the list entries too early during teardown.
This series keeps the entries available until the core has finished.

The first patch reorders teardown for MediaTek UART APDMA. The second
moves TI EDMA slave-channel cleanup after DMA device unregistration.
The third preserves the MediaTek HSDMA channel list and withdraws the
OF DMA controller before unregistering the DMA device.

The affected driver objects were compile-tested on arm64 with GCC 14.2
and W=1 against next-20261130. Not runtime-tested.

Static refcount analysis identified the problems. An LLM assisted with
code review and patch drafting.

base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8

