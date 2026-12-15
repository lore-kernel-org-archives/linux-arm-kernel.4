Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67699606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 22:42:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=04dTAyY0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=kKul4c3LHxGtdDJwbF4gerO2O5FWNmZAG0W2fDxuinY=; b=04dTAyY0PuZfN5m6JieCbEjtR7
	72S+ORU6RZomPschJ9HfxU9ucgSGRXuDyqcf6b/g0LRdoalRyNTXeRV1rqyoToSn/ZbHTJy7gzUjP
	Lg7TOEqGMDWvaPHHOiHymAuEb1CO15S7JCHOjgqAg7+8dcUnylQu8y0AZwxSar7qzTqko8e35x5Jn
	01sGbK86jqdgAuf0Dko9GEANu0fY+ulalh5QuQhT+9Br4VMZGdHQPkaPo+s7CaoNSWOpHmg741QXY
	HekuSg8Yz7g9ADUdRj+hJaqpnNK3CLFktpz9Cz2L9VKEkYesXlP10yEm07Kh5Jq+FJNBGPm0SvfSJ
	JEw7uMag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbEG-0000000BkHL-1MCb;
	Tue, 15 Dec 2026 22:42:40 +0000
Received: from mail-wm1-f47.google.com ([209.85.128.47])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbEE-0000000BkGg-0XS6
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 22:42:39 +0000
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so11141855e9.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 14:42:37 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374556; x=1797979356;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kKul4c3LHxGtdDJwbF4gerO2O5FWNmZAG0W2fDxuinY=;
        b=Ygl/nJaimZLo85cdIdEc51kn6jzD8+n0WjE2x//gxUIdNZWy3ULD1H4DtiYxtzJ7H6
         glU86SizezinT94Or3XGpIT/K0AiwWZM+CXEQEajqxGagaVMix2IGk7tjYKyaJdeuhQG
         2OuGkOLgvYKf+chNzj+Ks/Mhm3TzNUV8sb2VDaSviCBFi3/hkxxwfLBfgaMFZsXqecIe
         ZZf6dX4RV5cukr0JGGE5z31DfhKxslRqbpzikWNXpUoiVAl/gg/cu3fmf95VPx7J/64X
         N7KD+pRzXxKBbvPTRVwAwclE6jSaa1WuFgjRNbi2/hzhzL9D7IqTUK+O1T/LbctoY4sq
         MP7w==
X-Forwarded-Encrypted: i=1; AL+hErEtgjZ2h4LFLRlZFDXkIPOIfW06ouY5D/lVQUieOBoaBfUqUy5JyILP7LuZ+ZpX4wnlmZDymbqh1eh2Cmu/gSrX@lists.infradead.org
X-Gm-Message-State: AB4q+uF6pZcL/ziM/ZLI1/FPKCPrKE4GYyLWlpTivrEBvjCe2T4CzMuQ
	DwNCwVjI7TsGfzHauTipomI4IP4WBi3mN6CnLsQi8aqXpipyf4gzn4FH
X-Gm-Gg: AZFdTZdnqy2KoeBBV8RrdCRCHWU6+IzHg2h0i3RpL+ETNiKrR/0iw9jE3BCfHekjc4i
	FKvakQBWwSe49QR1FdzlIjQR53AiJqZlc+dp4kyHipXAAzx3MxzN3tBxUuvBbd1FX6fIfcwazVo
	0Pqg0QZawyGOX2QwZy8qyrGxRgPR2QHPIp/5mvOs2rCTMc/12qwx4MmsQheyJgBxqrhqrsGKXVf
	ZLU9wekqb5w+22ZQcxAX/EH/XVZxEHxBOLrJNqgGARHoPp0AYVwYTNjAL8D3uLT0HoH5e3Ut/df
	pbiTH+KYG3Lftek8Sd/xhD2TvMbIrqbhTnfdUH9fI5E/zjCDsSk2CDIBMNuFw6M3t+pN8wG+qjo
	qkssUrJkSYjEaHqxi4a6F5zolzE6tOHNN+u6wbpqCcUA9HO2g1ubijRBkoB8RwVi25lLx4sVbdk
	KFlnUY3p1NpvcWQ9Vssi4hYbV3XMuJuW/81irXMYS0QDHWdlgSruExwgmLGO+nfk7kz9/XQPmEb
	orYwbY5u1pKZJf6kXxlG9m7O8hj5vvoSJ9YU2g9bwvEm6/rRdxD8a07pBMxwp/Rjgs9hZei2mPE
	4gLG4PIwFcXYzDCeJhPGsuQwJ5kFzrhJtUOS+NbJCl3KKy1/RkT4BROkCzFGWYkHZk0mONfMZsk
	CnJGZarYe1P939Xv4byXY8V/U
X-Received: by 2002:a05:600c:620b:b0:4bb:6a2d:b438 with SMTP id 5b1f17b1804b1-4bd9324d786mr8642115e9.0.1797374556336;
        Tue, 15 Dec 2026 14:42:36 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89efe9sm1268252f8f.20.2026.12.15.14.42.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:42:35 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Ulf Hansson <ulfh@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	linux-pm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org
Subject: [PATCH 0/2] pmdomain: amlogic: two fixes for the T7 power domains
Date: Tue, 15 Dec 2026 22:42:31 +0000
Message-ID: <20261215224233.292859-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_144238_171123_FD2B56FF 
X-CRM114-Status: UNSURE (   9.91  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-13.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Two fixes for the T7 entries of the secure power domain driver.

Patch 1 moves the four Mali shader core domains under the Mali top
domain, where the Amlogic vendor kernel puts them. Today they hang
under the NNA top domain. No device tree uses these domains yet.

Patch 2 keeps the eMMC, SD and SDIO domains always on, as the vendor
kernel does. When system suspend switches them off, the firmware
switches the eMMC domain on again at resume, but the controller does
not answer on the bus: the first register read never completes and
the whole board stops. A driver resume step cannot fix this.

Tested on the Khadas VIM4 with pm_test=platform, which runs every
driver suspend step, including genpd switching the domains off. With
patch 2 the board resumes and the eMMC, SD and SDIO hosts stay bound
without errors; without it the board stops at the first eMMC register
read after resume.

Lucas Tanure (2):
  pmdomain: amlogic: fix the parent of the T7 Mali shader core domains
  pmdomain: amlogic: t7: keep the eMMC and SDIO domains on

 drivers/pmdomain/amlogic/meson-secure-pwrc.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)


base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.56.1


