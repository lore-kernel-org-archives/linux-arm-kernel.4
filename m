Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45AFC606A682
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 22:53:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gNxpDY6j;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EZh+4Xzo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Content-Type:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=puCsvY6a+n/rBIwNZKHSGOB0BjHaNBARHhR2kQQUVKE=; b=gNxpDY6jqgdj6K
	TJai7yY0sbehn2cXvfSKOWk+p9Q2aotruIhy/eQkQhVIBRhlkseyFu07omCSwE2GpWzdmT2ePIdsw
	YB2yOJ0BeBSLwfuUq1J7qjDDthwzJrc0ZBlnPX/zPsTHF4KLVNAtfelhd83lXjXgP4rL1GcbLidoo
	odel++iRPE8Q6BdtC/WR+gRo7x1F9F4baMQcCWtqWB855OJEX4tWB/2cYXLO0NLqmrt9ToZ7Bl8IC
	MPCpxeJLP/ZouEQDiMEgYZv1w0S1AVqzxYzV5zo4L0icAiaCg/VigMFWmBUbMzc2d53i0nhu/gFWA
	ckWqlNw7XEg3vUBFPJVA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiJan-000000036Mr-439U;
	Mon, 28 Dec 2026 22:53:25 +0000
Received: from mail-dl1-x1233.google.com ([2607:f8b0:4864:20::1233])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiJal-000000036LS-0weZ
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 22:53:24 +0000
Received: by mail-dl1-x1233.google.com with SMTP id a92af1059eb24-1dc305320baso752482c88.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 14:53:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798498402; x=1799103202; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=puCsvY6a+n/rBIwNZKHSGOB0BjHaNBARHhR2kQQUVKE=;
        b=EZh+4XzokX6HxBT2P1ujs8OWvZMMLT3jpr2iclwKyXl180VUX40aef9K4CAUsQ72D0
         Q63YpQ9y6sqMXz5xj+gR7ZvDhjIc/FXt6KFDu3LGHEXhEOTUY5VnkT/6beM4NZpCvxyc
         tVThNk118ohncFH1c47DRsfRK2vMMwgM4IKcVSZLzmGomVHV0rW1yFf94PyOkRor5f0q
         jqucsRAixIOjTMVy7USVoCqd8xDFuu8qbAxeB/Ptp8MDQ7DQThqL3tvCtDdmzqHuWbe3
         EScXEA0hJ/CwGUiw79P99E8zo1DOKO58LcGOISag2TKt2JoXVw3+s740rjs7t9znOSMS
         5/Qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798498402; x=1799103202;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=puCsvY6a+n/rBIwNZKHSGOB0BjHaNBARHhR2kQQUVKE=;
        b=C2gDIBqW121vYN4n+tcJPmghjgUZHuv9XXg7xgDy0IH88FsC95NAI2CwVWpCi1qNaO
         Q4zy1elaks9+oaVXYrMCsv9hYRJj/B8iZ6HFDgpCuzrMOiN3yCF5jfrp2ahqZpI6WqbQ
         9YqN3hzjhUlEwzrB3hf3RlUE/4sVcW2k+Wfn8fly72bZhoJKQGOUSLvMTND8wFelRm2y
         WP0a68FqM6Ek//YvlOD6+6BBFOX+zBxs8cDc/gijZWWxQV62XIgyWZfSLAKYvKpF4obS
         Osk5F37Cr9P9y/vkgXppo1UZIlN26xH2XiHczvNqVHVTiGU4Tngr1+4UdzgZBEqGKCNR
         xuWA==
X-Forwarded-Encrypted: i=1; AL+hErH+MCM5g2deCfI3YKKd8+eoWrY/qKgG/e1UNEcEgQWkwCxdrdkztGEb6P0P3wHTcsLQPn+PtCikgAAVpgveNFuh@lists.infradead.org
X-Gm-Message-State: AB4q+uFCkMP1EKnEO4ZKvldcYgRSriD32MCq77VriKF2EckGMEBEHecu
	koh/3D7Rjc9TD/Wy/pCbSM+BT+/bJi7z5jMMwXpkAof+sQe1eV/GTaq0
X-Gm-Gg: AZFdTZflmdLSBjArbx/vFd1vndmsw32nTGlCpgOhMgNDfe0zFCdn5rUQ7oABlD+1fFt
	9Bli+ePDa2WDAgrqyjzT0xjScTMG6ii9Ms43UGgNnrEzhIH0j2upk5Rs9PyArjWLAXzDErfg8TG
	jW94RKraOuxtqeQPn6VRUXFxkTVYUO+u7c2bYq4D6Z+rDUUabxB3XLlecqJWNkX0PIwLSLXjUAu
	s3Dwr/RputEV0VJkH+9tM+djQKNe/AEnl6qC8jQi8VxQKtg5UsMqM0mcNTYQYl0YAPntwWZEQYU
	3NfSivG7jKWjG5/A8muCUPgehiOGwpJMJ05ZYcWeYqj5/yLf/Si04RN8US/3tlzFw7Gwjxop1ae
	8stXTsCONzwNcMUChYGm9wegxpHlxlJ7sX7ziAKiinghFXYwr4+pRi/V5p3m3iepbKC89Mpg2Up
	LC0pjCxEFvCdos7umExvOmHqbI6tt5c9Q4tSbPBcK9PtLvXCedqe8FKzAfcd4U+SBMQkeYd4Kbk
	0YytH8blDn78ICx2F97ByTuPPQEdU1+y69hPJdz339VddhkRSfjO9mVnvr46UrRskni9CtAqFEH
	jhPnAR0BqlzJbNhj53tnWi7S7rmgggq6RGAOiECxMCQqvBVmg71S4CHCSzNVLtGgUmEwgsTNaki
	3H1oszdykNv+fZrF40BlIOJAHfa41ldWCOwwyWhSMAeplhH78va/ZqHvlRF90Ut5ViNGJH8vIIP
	JR
X-Received: by 2002:a05:701a:8155:20b0:1b7:7abc:76f9 with SMTP id a92af1059eb24-1c9b6b6c45cmr20033720c88.12.1798498401709;
        Mon, 28 Dec 2026 14:53:21 -0800 (PST)
Received: from localhost.localdomain ([177.37.182.76])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm85607251c88.7.2026.12.28.14.53.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 14:53:21 -0800 (PST)
From: =?UTF-8?q?Paulo=20Jos=C3=A9=20Rolim=20Braga=20Filho?= <paulojjj@gmail.com>
To: Brian Masney <bmasney@redhat.com>,
	Ulf Hansson <ulfh@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Georgi Djakov <djakov@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Russell King <linux@armlinux.org.uk>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Artur =?utf-8?q?=C5=9Awigo=C5=84?= <a.swigon@samsung.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Hans de Goede <johannes.goede@oss.qualcomm.com>,
	Maxime Ripard <mripard@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>
Cc: linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-clk@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	Alexandre Mergnat <amergnat@baylibre.com>,
	Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Xuyang Dong <dongxuyang@eswincomputing.com>,
	linux-sunxi@lists.linux.dev
Subject: Re: [PATCH v4 1/9] clk: implement sync_state support
Date: Mon, 28 Dec 2026 19:53:08 -0300
Message-ID: <20261228225308.14967-1-paulojjj@gmail.com>
X-Mailer: git-send-email 2.54.1
In-Reply-To: <20261206-clk-sync-state-v4-1-5990a685ecc6@redhat.com>
References: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com> <20261206-clk-sync-state-v4-1-5990a685ecc6@redhat.com>
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_145323_294505_FAA6E73F 
X-CRM114-Status: GOOD (  14.50  )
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Brian,

On Sun, 06 Dec 2026 20:49:34 -0500, Brian Masney wrote:
> - The sync_state callback will be invoked for each clk provider once all
>   consumers have probed.

Thank you for this series. It fixes a boot hang that I can force on my
Radxa Cubie A7Z (Allwinner A733, sunxi-ng clock driver).

earlycon does not hold the clock of its UART. If the UART driver has not
probed when the unused clocks are disabled, that clock goes off while
earlycon is still printing, and the board hangs. To force this, I kept
8250_dw from probing with initcall_blacklist=dw8250_platform_driver_init
and booted with "earlycon keep_bootcon":

  without the series:                      hangs (1 boot)
  without the series, clk_ignore_unused:   boots (1 boot)
  with the series:                         boots (3 boots)

With the series, the clocks of the main clock controller are kept, as
the log shows:

  sun60i-a733-ccu 2002000.clock-controller: sync_state() pending due to 2500000.serial

In a normal boot, one clk_summary capture of each kernel shows the same
hardware state with and without the series, so I saw no unused clock
left on by it. The only differences are mmc0, bus-mmc0 and their parent
ahb-store, which go on and off at run time with the SD card.

The kernel is v7.4 plus Allwinner patches from the lists (the A733 clock
driver among them, now in mainline) and local ones, one of which adds
the CPU PLL clocks to the clock code. Both kernels have the same patches
and configuration, apart from this series. CONFIG_INTERCONNECT is off,
and I did not check the power domain part beyond booting.

The whole series was applied, but this tag is only for the clock path:
patch 1 here, and also patches 4 and 5 if you want to add it there.

Tested-by: Paulo José Rolim Braga Filho <paulojjj@gmail.com> # Radxa Cubie A7Z

Best regards,
Paulo

