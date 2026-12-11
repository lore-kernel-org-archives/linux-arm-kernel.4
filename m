Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40571606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 22:33:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GrCRugTt;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UFDwMYnG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=kIrPHXTzOylCJz7qP/hzDartCXJypTN6d588gKlFSNQ=; b=GrCRugTtsfrBBDVIR6hfaFh7W8
	DgbFMeo/uMJOi2kXiC28hvBUoiBCkzvq0lr7XktMFCQVOOaaFFIWZ3fgdB6FEy30BVpiojat/34UM
	PlF0nWvt48aD3N9H7iplttptLPlTIu2HGIkN+lsysy1QoeGoJd94LwCnBId3fELdx9EXP27oAmLfa
	Wqb/ACgMWuxGnvuZrUUil+0xqw02OfemqwRtWWGOOj2wkjFpppGc+Nr3OdlqJnYoxNy3AO+WpZxxs
	Ri//RTwJnTXi3t+X3DvdIhP6lqXI5Jjxn56FdWAh6WoQ6dmwDjeYDGMHypinRRjuLrsppitbVfKJI
	svDFH3dg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc9BS-000000026MG-46Uv;
	Fri, 11 Dec 2026 22:33:47 +0000
Received: from mail-pl1-x634.google.com ([2607:f8b0:4864:20::634])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc9BP-000000026LS-1Vvh
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 22:33:44 +0000
Received: by mail-pl1-x634.google.com with SMTP id d9443c01a7336-2f11330e550so8264125ad.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 14:33:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797028422; x=1797633222; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kIrPHXTzOylCJz7qP/hzDartCXJypTN6d588gKlFSNQ=;
        b=UFDwMYnGy35TOD2vDBOqPvt6/HGNqUGq/FHP2SM9u1EbKpmKQZVN1/tJH/Jj35Miwp
         mkWn8FRaTp0xp/N/zZLRUZxgGEWDn5MADHtG6dq0ZUb/8mzgSFgOGTpm0aPScJCRmEgo
         qGAl8G13p2a4O1celhFl2Zvi7v7Tpueq5vBNBti0efY20GHG31cLtFBlkz81xa8jtmwo
         5pPsso2CYtkkaVL17jcj3n8Crn9X8cSXpFklaJRcMH9h0nML+14U8z+cbM8NzKJ4mOZc
         UiQOUD/k0EgvxnBLGARFZLxQlZehDtlujDv7g++qdW8zQ9PyPlXuPZSPjS2FmCANnpfC
         gMmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797028422; x=1797633222;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kIrPHXTzOylCJz7qP/hzDartCXJypTN6d588gKlFSNQ=;
        b=k3Mu7Ta/WagrIJ9j5VlJnidgk1XXPIjUHp4vCbwfsTWFd7CrQ8w2M8fQMfCVcnOOzs
         LdZg7CDuXiOARziMxDje3qoqoaPuOORQ6FOqbTp6SPiIoup8pfxga0MuwwuNEgcaKMkY
         2fejFV0GfGU4jGvm1vBHogV9cQEPTJeG7AKTfERJrLeVAQ1mb4dDpdr7Z1SFUG0KpS1h
         t4XndzWe1UbGr9XNx4Q4ULTM6ecoIsk1iqJ2VC+MO71f9mAislTLuNpwucM9E5lZVD6g
         YUC93BTXwJS/DWiWGJG/rlFelZpP6bemsD99YkjkPOfeQzl8NL+SaOdi/S/xLNtwJGsf
         Qe2A==
X-Forwarded-Encrypted: i=1; AL+hErFfMDNPeirvVQUW9cSLTnRqC8k3SxRE1zTu8HaJi3q7J2gBbvo7uqEEuIB7zORJRjAUb140/d8ktJlzpvJTJJdq@lists.infradead.org
X-Gm-Message-State: AB4q+uFqsIU3zHX3W9PdEXFXmmuZ5YqYJkvl6syHJ+azZI6CHqoc0+an
	c/h+hkHdfnd9ixzkhobTMBtJVcGGrBUvkvGMKYr7ili8Rs4XDDgHAuKL
X-Gm-Gg: AZFdTZeqTe47nOhCWsOVW7N5bk7s9oWGlqbfL99VzkjPRBbnMc5yHqoGnVvIgDMvg7a
	KYEPte3lp23W3hVBi0a6ng12hs7d/sa7QXukiM1HV8/4zNd9pb97XiYwdjfQaJnQ1elJKKva4Gi
	drVR0puowwZxn48OcFvfSPlKpjp+brKNxzHhB/CNrqmnreZilSeQJ26Fd2/jKl2978Zyv9Zi8Tb
	1M7S9+cBtyQpPi+ARyDYtn6EuptjixQbJFaEqbtioFKbaRyw976mBGTAOyXzwiSE4Ijis95XLwM
	nf8oM9ekUGqLjK3mRdThJNO2MSFpnngt9WiLK+RXhBddY5Awx+S0+y05QVGKXzgDe1ncMrzoTVH
	6s39mYlLak8Qjbm8n1Qft7vJbUbY/+UjGU2bMx2Dyo+Uflix85evTi4JoiNcNaKxANAdAHhr96R
	3MMwKjz4qPNyUUtqC3w5BC2y2rHMs51XvAzJdhHlxMHR2PvNInmE+CbM6A5aTH95LmmKrk9P8Cc
	EA5c8YD5ErTuxIFbWF37TFsHIuz4aH7SKXEDnVEEqmcNUgV4VhKxtekKR7Ulabj5wq/0sIEzIpX
	FrknDMoppNTkF1+Sfc2puDmbhZdujydzVAdxrceYdg8WOWtLBOGPqIAbkA==
X-Received: by 2002:a17:902:f650:b0:2f0:a8b5:431d with SMTP id d9443c01a7336-2f49f579e91mr227105ad.21.1797028421893;
        Fri, 11 Dec 2026 14:33:41 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac5:661e:3050::4d0:31])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a40c9sm26709975ad.51.2026.12.11.14.33.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 14:33:41 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: linux-watchdog@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Wei Xu <xuwei5@hisilicon.com>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH net v3 0/4] watchdog: histb: Add HiSilicon STB watchdog driver
Date: Sat, 12 Dec 2026 06:33:21 +0800
Message-ID: <20261211223329.1541021-1-mmyangfl@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_143343_405165_91113D6F 
X-CRM114-Status: GOOD (  10.38  )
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

The watchdog integrated on HiSilicon STB SoCs reuses the register layout
of sp805, but deviates from the standard sp805 in several ways that make
the existing sp805 driver unusable on these SoCs. Add a dedicated
platform driver to handle these SoC-specific semantics natively without
regressing generic SP805 users.

v3:
 - drop "hisilicon,histb-wdt" and corresponding descriptions in Kconfig
 - reorder node properties in DT binding
v2: https://lore.kernel.org/r/20261124012755.328774-1-mmyangfl@gmail.com
 - fix issues reported by sashiko
v1: https://lore.kernel.org/r/20261122065549.3265519-1-mmyangfl@gmail.com

David Yang (4):
  dt-bindings: watchdog: hisilicon,hi3798cv200-wdt: Add HiSilicon STB
    watchdog
  watchdog: histb: Add HiSilicon STB watchdog driver
  arm64: dts: hisilicon: hi3798cv200: Add watchdog node
  MAINTAINERS: Add HiSilicon STB drivers entry

 .../watchdog/hisilicon,hi3798cv200-wdt.yaml   |  52 +++
 MAINTAINERS                                   |   8 +
 .../arm64/boot/dts/hisilicon/hi3798cv200.dtsi |   8 +
 drivers/watchdog/Kconfig                      |   8 +
 drivers/watchdog/Makefile                     |   1 +
 drivers/watchdog/histb_wdt.c                  | 305 ++++++++++++++++++
 6 files changed, 382 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/watchdog/hisilicon,hi3798cv200-wdt.yaml
 create mode 100644 drivers/watchdog/histb_wdt.c

-- 
2.53.0


