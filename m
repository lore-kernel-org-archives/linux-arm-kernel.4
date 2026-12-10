Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5C0F606A325
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 13:08:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SKtCme4f;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vV410Czf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=WQ+b4fON4V/HQkLJMpxPaON5+9kYqEQqlSCIqeeNP0k=; b=SKtCme4fI5a6mW
	2GClK8nLqWWNaetOZA0XHlvDtXmBfefmBwpruSAcAYB3WLv7GT9dpbC6VR7DK+R4WOQ/Uk8ORONcK
	VMSbvTmcPV8YA84HojfQOxIBXfrScuBghQZVoojVJSroOrm295+crumh8Ku7sy6k+G6oSsFdrLYpa
	Wz7A499HFAX4XhLHKa9niwgCgclOfINRhJnUKLyb+Ovdblqasoyq/em5U0d6kyAaAQKdTXmiCaaHB
	5VVK9K2rkjqI3eOWu+ThWpumFVfGPng3rhGjdhMV8fR8Z6lSX3pYURHpCyNuJMHvie+Wi9zz+pTg6
	A/lHPfoeD7QyCM14jPnA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdsN-0000000FAgq-39QS;
	Thu, 10 Dec 2026 13:07:59 +0000
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdsC-0000000FAWu-37PO
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 13:07:49 +0000
Received: by mail-wr1-x42f.google.com with SMTP id ffacd0b85a97d-4a42b34e930so1822288f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 05:07:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796908066; x=1797512866; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WQ+b4fON4V/HQkLJMpxPaON5+9kYqEQqlSCIqeeNP0k=;
        b=vV410CzfjiOhPxkGdT/aSTZuvhO+BilGdMJwUH36otKKc6nWECxbODc1yr8g7d6GaG
         vloD9srBxw2B436xrihumb/gP0/YzOjL3PCZCC9YEA+3aN8TnNSkFBZFOBsfokXfJnVz
         bAOoN+IxPdffr7BYw5abi9wXTpH9Q9LloY+8vtV4aMiywwb+6wYonOExNDG9j4hC4JbT
         E1dBQnZce2b0JEMOxM4aqSKIpFJk1+vMRDJcD2SVHCYlLtCQfmBakRfxTpnEDe8WNcLq
         gomozt+3i8QFNBkXrcYPGBXpNI8OAM78DWgT85TN0D6FnoLA0iRJLCFGm7C0MjnjuF4l
         SkAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908066; x=1797512866;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WQ+b4fON4V/HQkLJMpxPaON5+9kYqEQqlSCIqeeNP0k=;
        b=2QKQhT5lt4mSg1gvt2pPuDB+EO6nO4scip81hVcyNoeUfB6ONrwfglcGmC3azRFtav
         XhYGZnmfyMWZhq3oeIX1H8SNm8kwgWTIYTyA9DDLazIXKDcCIH1TP4GPzdZoVYekj82e
         QgD2is0HOezcid7K8gEoXU2aHK4Xg+LhzMWmeBKXhhHpezAxLMT7dxQXokBkYiI0mzXD
         wWgOa4Glwla7q5DDYodJ2sPTz35T4VVDf3uism+EFzbhQWm1q5lJrlmSdkjoS8DZxMM1
         UO1FSBm/1+hchQaKtfoSftJthIAYpCu0itwGBtfS5itmBaMNplay9Kd69DGr18sh1hmD
         rjeg==
X-Forwarded-Encrypted: i=1; AL+hErEK9mmzRqUe4tMm7uNdLm7HDybF6nNWjsjTDjOVm0kHCaBT2bDVdJsz0G7VE1h8rRVpzE8+HkbyZ1ZoxEdvlNM0@lists.infradead.org
X-Gm-Message-State: AB4q+uEFLkFlRwuJ/FJgI0C0ZIlDl2yZ/6+IZpKhQhVNx+yZJGBF/24U
	E7r2h8rJnQRGVYwsgZmlVpY9bX6VAixmVsFpVlEjE7459LC9RAqhm1mNI7XPjFfV0Xg=
X-Gm-Gg: AZFdTZfADT5YM4edM353incQZhllr2rE8KXr92jF5oeSKCaQ6ujPiAZUeXsLi5n+bjj
	MA3X3JJMRGxp4o8Hja6COToXSCM8PeITqMgr6+rJdBvZ4DiTNRnNW6zC8H0FyABG33QG7soWyZd
	zcIPHn/b/hwUtJg6x7CV9LbvLg92KoBCTJE3MDA0HB4iK9Hw+kSOEg4BBjFpdcFM71rvcA6K2zq
	5rQoC+RkVvsF7ScK1tRXTEO0Pl4eF4dw5oYCMR1AvVzmvGUNqkkKcyhvRnDvnA9qezsgiRCoJgg
	/+A2PJuiWDlTHrOtvKIetOi49VrHT8O9N44lyOGvnQ51cQjvTqCnBZsp2ttCfpa28iB4fIp97hn
	0DzU8A0RtQa4mapIBmJ8CsekRcK6yAB6fAZ7oFHXz36eEjNq43H8rqHsBw8Uq+lRa+6hizlyw6t
	xhHNDIVuOmUuIL19nW5385wiUiCBjMvva9xTI47/ufRq/mHEFzxvCBH2o/LT7mI4YQjijZ7vlqU
	cJ3xlCpuL27hRcKrradqTAe+QLcF0qu2d1icVb3QC6mJNtHDj4qPM/vIOKAgPH5uXyqHWdQ+B1S
	nRY7thYEM1bUnMgwsD0RbGHO4qHQGsr2ZuNDXGr7HGi4s0N/uhI=
X-Received: by 2002:a05:6000:2586:b0:4dd:f59c:d5af with SMTP id ffacd0b85a97d-4e04cd878a3mr10126759f8f.48.1796908066001;
        Thu, 10 Dec 2026 05:07:46 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0295c5036sm13035840f8f.43.2026.12.10.05.07.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:07:45 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Weihong Guan <weihong.guan@gmail.com>
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Simon Glass <sjg@chromium.org>,
	Jonas Karlman <jonas@kwiboo.se>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 4/4] ARM: dts: rockchip: Add Luckfox Pico Mini B
Date: Thu, 10 Dec 2026 14:07:42 +0100
Message-ID: <20261210130742.2028484-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208165948.1280063-5-weihong.guan@gmail.com>
References: <20261208165948.1280063-1-weihong.guan@gmail.com> <20261208165948.1280063-5-weihong.guan@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_050748_806865_0CD3EFC7 
X-CRM114-Status: GOOD (  13.94  )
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
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 8, 2026 at 16:59, Weihong Guan wrote:
> +			partition@a40000 {
> +				label = "ubi";
> +				reg = <0x00a40000 0x075c0000>;
> +			};

This partition runs to the end of the flash, and that breaks the
second flashing with the Rockchip USB loader (rkdeveloptool in maskrom
mode). The loader reports a flash of 261120 sectors (rkdeveloptool
rfi), that is 0x7f80000 bytes, so it erases and writes the NAND only up
to there and never touches the last four blocks. Linux UBI uses them,
so after the first boot they hold the EC headers of that image. When a
new image is flashed with the loader, the old headers stay there and
UBI refuses to attach:

  ubi0 error: scan_peb: bad image sequence number 2147434259 in PEB 940, expected 1819784919
  ubi0 error: ubi_attach_mtd_dev: failed to attach mtd4, error -22

rkdeveloptool can't read or write those blocks, because the loader
stops at 261120 sectors. Only its block erase reaches them, and every
flashing tool goes through the same loader, so the partition has to
stop before them.

I end it 1 MiB before the end of the flash, which also keeps the two
blocks that are marked bad on my board out of it:

	reg = <0x00a40000 0x074c0000>;

With that layout (on the kernel command line) the board boots from the
SPI NAND with the root on UBIFS, read and write, over several
reflashes. With that change:

Tested-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>

