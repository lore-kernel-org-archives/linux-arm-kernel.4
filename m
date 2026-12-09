Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C318606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 19:19:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ng2yLAkp;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dF6Lc20+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:Message-ID:Subject:Date:Cc:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=7E8e6gCr4OMx9XWopO24lntNl30QQR6Npu4a2I4fPSg=; b=ng2yLAkplNLjgawWmOoyaf8G22
	RMj4fdpvbqSa7hMgLJs3T6OlMulJZ95wEvmTBHalMhy/kg9bu/W5OQQRlRtCjfPLeuhMlqqB1VVL/
	sGvTJSI/ZIAN75OfWI1fqnrHXilrUcNneif0nSjBLqYQ6XkQ1JLrKqN/ir7J9tYpyRbU+xAv2q6fQ
	6EpefshTxtR++WHR23syUBe9sYbERyYn9YGN1+MxnpDopCxu+/mMcTy2ouJOCJFDoPes31KLOTvLY
	CAlzHX5o8TNizEcA494Qub2lzVFyKXOoHxXpRrXdpkT85QMHIywdbOC77cdDpxEGEsHzC2qPfOwMZ
	WAiHzl5g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNBx-0000000D3yY-3SV8;
	Wed, 09 Dec 2026 19:19:05 +0000
Received: from mail-lj1-x234.google.com ([2a00:1450:4864:20::234])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNBr-0000000D3pg-2Nen
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 19:19:00 +0000
Received: by mail-lj1-x234.google.com with SMTP id 38308e7fff4ca-3b0967fbe4eso1412301fa.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 11:18:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796843937; x=1797448737; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:message-id
         :subject:date:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7E8e6gCr4OMx9XWopO24lntNl30QQR6Npu4a2I4fPSg=;
        b=dF6Lc20+YjWRA20BafCUJPkjM6AK3VdL9DJRyhvhOzCVT3J9k8dBxOE5vlmfBNubLV
         XZJLDqEiFq4/htUFmUjOQC1yTXuzcWCl4oEXs4mdGCgQ9Vh+R0jmuNbWkJCjix6Pur2V
         exl8X5l0dd+o+yIi23r6kJKm2GDCI+15jV7CNK2zT9h/9tSmc4Ua0scm9+oxSe7pLZsr
         nZFyWjKQrPmVCfbe8U/ajj9OjD4vpYvb4jjfTCOZeRNR/acNZ0pkhN6GD4SOY6gcA4qW
         lnOYu/4quGF/L0tWPO6cMCC/5wmcIQp7dDi4wvZQM80ZVMivziIkmg14BZwUlTNlIHRw
         FTig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796843937; x=1797448737;
        h=mime-version:content-transfer-encoding:content-type:message-id
         :subject:date:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7E8e6gCr4OMx9XWopO24lntNl30QQR6Npu4a2I4fPSg=;
        b=xINbj51URFAKY7auazi9X9LMBpqoS3zUzdx6xh0/z/5kawWK6oy55Rx2/5OI4K08Eo
         n+YyHfhAlLbG4e0wkkkcWTfmubQ+c+4mb0+ibCVMvFV03M4/pflV/E1uqkDMl3m9Sa53
         DtasvahPU3ZjtifcScKNtNB9PS8Ob/+EJlxoPiLDDxJaLyLf4A50MGussJNdJhD+SBuO
         W8Hliaf0C5p4Q5UlWCOgvQ9gVcssjUcHPvzdDBEEzzQlX2s9n+NIi4X9IvAk1vvXI8/a
         VsvlUJLkzOfTx8vy2JueKVOqYe1B1avmf/tlX8thLsLV0KFjQOxtV8osBF8eRNchBDaI
         JMsg==
X-Forwarded-Encrypted: i=1; AL+hErEjbczo2BoqxF4c0c5R03M7PxlLtLSaGL093fycTUzl7qvKWin4j49IDhi1GvnTdn0OcMqzbgV0RxA0lS95G1Qx@lists.infradead.org
X-Gm-Message-State: AB4q+uFY+3tBolrAQaQ/ooTwd1dqwSx+G0Wok3IJAmILJFNIcM6DwLa0
	FT9XJWSSxHSqkEa85HwEQ+calTdmeAyiY70RoVqOyweATZuH2sOqz1Ex
X-Gm-Gg: AZFdTZfPkGWY7ZHMCEDU3stJItJFTE1YyJcQuuNtw4ML048F+l5gMsW1KU5LzB0hXDX
	ijVZBtrbz0Mwz6Xh+dnb8C0VxaHAQm1dWjwbv1X3gKqh3kR9CH2v82hxWPwp5ES/rpR7lhhOEsg
	1K/+MGHntFO2vhNuLkopIoiW9ly5mfW/he5STcbGGLT3ietJHWSS2pJN0COC464h/jN93Cnf1/f
	O4CnJSWyy8hbhTGb8TafkuXh5BAOg7TpqxPf9XcKJhZcI6McVE7LLGEcdcdaWh5nvTp8WTW4j+h
	4KMcJ6gwu51tCNMkWrA5UeuoOBlnbsh7ptWnbzGMlPd5pcuIXE0MN8FHrlClspSXBj4jdNTQ0yN
	EdlpwjD6t7aQ1xBAwGC5jMissvPgOLdrUiIFzHHDL6kj2bOpADOd7huVnyiPE1vQVF2kEfg3841
	rk0x+N/UWWWyln79muyD/3v6SDEfEJbtKaoYvfkdcjev8gDnIGPo2K7EMwKQB0wYIF11xX1JzeB
	DK8P3ZYrJY6/RnPivbLpvYXkQ+sLfIqS+YvgQYBPiRKPsHi1iTemL19SIYoK6s2Xk/FHq8IsNyd
	YnUflu0aJSdvZlGCEDnQZjpIV1esDyw/rauzNyoNSiSDcewS3FH/NMec
X-Received: by 2002:a05:6512:6ca:b0:5bf:f5a3:9a1d with SMTP id 2adb3069b0e04-5c3b4a208b3mr942417e87.7.1796843937401;
        Wed, 09 Dec 2026 11:18:57 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b04583a0a5sm6765541fa.12.2026.12.09.11.18.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:18:57 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Olivia Mackall <olivia@selenic.com>,
 Herbert Xu <herbert@gondor.apana.org.au>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: Uwe =?utf-8?q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
 linux-crypto@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 22:16:11 +0300
Subject: [PATCH v3 0/3] hwrng: Add Cortina Systems CS7542 TRNG support
Message-ID: <20261209-cs75xx-trng-v3-0-e53888ee6ed0@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_111859_627183_21C70AB7 
X-CRM114-Status: UNSURE (   9.67  )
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The CS7542 A1 has an Elliptic random number generator that returns four
words per request. This series describes the block in DT and registers a
polling driver with the hwrng core.

Since v2 the driver acknowledges DONE only after observing it. If a
blocking read times out, the next caller can complete the outstanding
request. A read that already copied a block returns that byte count. The
binding is unchanged and carries Rob Herring's Reviewed-by.

A register model exercised blocking and nonblocking reads, a completion
arriving immediately after the final poll, and a partial read. The
driver compiled for ARM in the Linux and OpenWrt 6.18.66 environments.
The timing tests used a model of status and write-one-to-clear behavior.
Codex assisted with the review, fix and tests.

Based on Linux v7.4-rc4. The series applies independently of the CS75xx
platform and clock patches.

Previous revision: https://lore.kernel.org/all/20261124-b4-cs7542-trng-v2-0-0192937b44be@gmail.com/

---
Fil Dunsky (3):
      dt-bindings: rng: Add Cortina Systems CS7542 TRNG
      hwrng: Add Cortina Systems CS7542 TRNG driver
      MAINTAINERS: Add Cortina Systems CS7542 TRNG support

 .../bindings/rng/cortina,cs7542-trng.yaml          |  43 +++++
 MAINTAINERS                                        |   7 +
 drivers/char/hw_random/Kconfig                     |  11 ++
 drivers/char/hw_random/Makefile                    |   1 +
 drivers/char/hw_random/cs75xx-trng.c               | 188 +++++++++++++++++++++
 5 files changed, 250 insertions(+)

base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
change-id: 20261123-b4-cs7542-trng-1a1b9f1cd392

