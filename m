Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89283606A332
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 15:59:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=evOCtJBu;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tnxmr6FD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=CN/Gxpp7kdpxAoRkmOD5zdX+sapIQ3Hx8BAiLV3Qd9I=; b=evOCtJBuDLebKR
	4r3+O/E4qFqm/mZkAS8mTsltBH+fhPNVHRbGoK8CYjmbvYH0MjeLiSLxIeCm0cSm2+ZtsH0BMv7k/
	WrzHzsL1iJG7LqHhuCpX/lXkxIvNwTAxvz0GsMY4m56ShG+KJh0WceFJ3hiL5NsJO1kKXnZSbp/Lt
	k0oMlO0xeynoS1ftB/N+FSMNQizks/1qsLx8V/JXpZKQ8pxzAn4PUyDESrObZ38HGK3Vq+gjXFUuB
	6ZYhHNdwI+zs14Rv1qYldRkSowobNIHkVln84/Sdy4htoNMgig/p6KCLRV/L0h0R6JXRel9KxxABA
	ReXk9nk37p+FvweqsXHg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xewq6-000000055fY-0bIG;
	Sat, 19 Dec 2026 15:59:18 +0000
Received: from mail-pj1-x102c.google.com ([2607:f8b0:4864:20::102c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xewq2-000000055fA-2drL
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 15:59:16 +0000
Received: by mail-pj1-x102c.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so1576449a91.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 07:59:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695953; x=1798300753; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CN/Gxpp7kdpxAoRkmOD5zdX+sapIQ3Hx8BAiLV3Qd9I=;
        b=Tnxmr6FDtZOMxwKMtx8c9/0eBFLXDVGzwpOqYAYhupFpoZEAKFe2HaqAmg/aRm/y3v
         V5rZwdoS31PsvdPdsWr+MtLQreDINSSzAeizSfZix41g4cMALdTqvUi7lJ11crQUS4Cu
         588t4AgvClDWB/yIE4owqezR5+uIU/b0c6J9lPXuZLo7611zbnzOTtnoaXlCp1xxGzFR
         jIDQZQcuLemsgxijK9m00Qh2MnYB+S3F4obtOjfqeHa0rlnurBthzAoOTzPte6lNw3/9
         4v43SAmtNxvSbAVFtgurIcpb+b+9oR5syZrkirgfOS+nYfgiW7MwYlSM8T4sEqArjAt4
         XUTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695953; x=1798300753;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CN/Gxpp7kdpxAoRkmOD5zdX+sapIQ3Hx8BAiLV3Qd9I=;
        b=Qfm8GOHszdYPpAMenKxrOTJHdTUO+Df3tJJ4+2B3wGZiaX6X5OKEVlXZRPD8lx6e3v
         ZH0r3ghkaF5z/Q8rIKKC7IeNrO+3z0nWDkIc83w9RVKlT8CG2guDH4GBg0R+0KjmN1d+
         06IrLAsiYNzasmzcnjbkySrMZrdIoXg/mtu8AFp6lJ8XXzRZlEPubGf9ZbS/Foi88n1k
         MgnGt/bcroXBct/coWLYPmaxHMZFysmwKmK/bZw9P+7C9e5OhcJ69SlLh2JyWwNZFTDt
         M3/xJ715O4ru0uaMDej4l4rd++eLsgTN4DdJ9Mblp5xFM4jm1K7hEEWwhhjpcKOIkQcv
         GnRA==
X-Forwarded-Encrypted: i=1; AL+hErHzcYyNaulj6N8G0qGedZXoOMS04V8xsSZlsz0qVDZIJt6RQmBXyRXWZ19fOhZ7TKTqHnbWU+SbSrjXAhaRaK/c@lists.infradead.org
X-Gm-Message-State: AB4q+uFgMJ8PgdEHpxBmmGJDJvCofTLBvtpGI0HvmKIF1PFsRxl0ApXt
	tN/U0Wfsd9R27pPD9pQ9vSXRqMlcoBG4q7NcfbDPu1eCQeuuyfVjW0q9
X-Gm-Gg: AZFdTZenUmfcbmKMPwqIsZfupjnRuDY3uZz3yg1BO5q5PTdeEtrjqVlsQKlmY3Kb2V8
	JDcvXoMJs3lTMlE3+qEgEYimFuZwxqJKJ4lPG+JJ0fi3bj0EDKjziTK5geeMX5Qu53DhQsDiLR4
	8iYRY/o8JG6vmdbWSm5oyLSOF1nC4UWhIDdoBM/PNArdbkb6sN5tTQuCVe4HgEru2C4uH6Nr70+
	t/YJIMbYXJRcrsoVaLqiCZ6JqYIfvPtl2wkrDB6/RsrgchXSayz0cB2C0gzGOK+LhTU8N6ST/M7
	p0JLHBkfoXUn0MiXggqUtPyl3uEqZPOxMNtyUp38QMqLPmj4p7mKLnCxs8RpqV2g7oBs1Hkq5f3
	ieKLYvgjdQhaQFSWfPBvc/Sfzahud7XLAhALJNbJxs84/fvT2H6rmhKD2Tzg/vw2pTFA7y9M3Bl
	kStnbU4JPJWGgS7C2kVeiJoaRSOOtopEqwXxnQOMkLL7AUraqYQhLNdCBKK4KsCQ9tYgDVSm2hk
	8s9d4vKq4BhgRgwwgoHQO99OxVswUXOy5WaVWiy9Ph9sDMTQSrAcFPAqaRpdYxUNWbQno2vAE4V
	AhQXNWmv5YuZMPDhdwFIxI527g9x76Gb+pmQOw1Y+bqB
X-Received: by 2002:a17:90b:5650:b0:3b9:75e6:b9ef with SMTP id 98e67ed59e1d1-3b9b68fe816mr1747461a91.19.1797695953516;
        Sat, 19 Dec 2026 07:59:13 -0800 (PST)
Received: from m3pro ([192.227.246.212])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b08dd528sm3816566a91.14.2026.12.19.07.59.07
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 07:59:13 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>,
	Drew Fustini <fustini@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	soc@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 7/7] MAINTAINERS: add ARM/PHYTIUM ARCHITECTURE entry
Date: Sat, 19 Dec 2026 23:59:04 +0800
Message-ID: <20261219155904.38646-1-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261219155405.37268-1-idleassetsd@gmail.com>
References: <20261219155405.37268-1-idleassetsd@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_075914_807878_B246350F 
X-CRM114-Status: GOOD (  10.27  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add MAINTAINERS entry for Phytium ARM64 platforms covering the platform
Device Tree binding and Device Tree sources.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 MAINTAINERS | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 38fdab4554c6..04a94916036e 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -3463,6 +3463,14 @@ S:	Maintained
 W:	http://www.digriz.org.uk/ts78xx/kernel
 F:	arch/arm/mach-orion5x/ts78xx-*
 
+ARM/PHYTIUM ARCHITECTURE
+M:	Harry Bit <idleassetsd@gmail.com>
+L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
+S:	Maintained
+F:	Documentation/devicetree/bindings/arm/phytium.yaml
+F:	arch/arm64/boot/dts/phytium/
+N:	phytium
+
 ARM/QUALCOMM CHROMEBOOK SUPPORT
 R:	cros-qcom-dts-watchers@chromium.org
 F:	arch/arm64/boot/dts/qcom/sc7180*
-- 
2.54.0 (Apple Git-157)


