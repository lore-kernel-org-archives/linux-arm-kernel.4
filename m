Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78051606A334
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 10:18:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qX1Yi3Ju
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RYGdhteVNkpy/OPkmJ+negu335EaPaPSjxitKJFNtuE=; b=qX1Yi3Ju4rTvA5
	fskicooXxGmiPQw5OUVwTLHalEGcS13M5x6/WKzuuMGi32OjKCl7pc5Mj5UP2ZERkqLOj02ukyubL
	8lS/nzr8mMn4Z+g92ws2vuItmUN46S+EA4ZwtS8V9nf01pxjRdgEZpYjFVLVQP5hQfgTFb08qMq7s
	A5ybqh3cGdxSLqOMos9T29/TQ1A1d27d89g1cC+D7qignB1tDWiJdUP/AgTgDwhhvRulC+qqNDfGZ
	wMLIZ2Bgv7K/mv0SNzroObD4L7HGiACjyctAJk5UFpWUPwzVKkKABg0NeDPd5AqjIDdjKHvrqUbhk
	G75YkMDsMtHNqULDH21w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfwx9-0000000ANDH-1X2F;
	Tue, 22 Dec 2026 10:18:43 +0000
Received: from mail-wm1-f48.google.com ([209.85.128.48])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfwx3-0000000AN9H-48Oz
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 10:18:40 +0000
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso5048075e9.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 02:18:37 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797934716; x=1798539516;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RYGdhteVNkpy/OPkmJ+negu335EaPaPSjxitKJFNtuE=;
        b=zWMpbievELyyThx4DcU+Msw39NyZ63cx3hNPQeIDgBLUzYq5ItXREWQuN0TpOxhRt7
         l4HKcrz44BGyX+0SUT6IurgcqeOgP35rri+avuTzaSKqgJXbwavZvHR7qB+cUw2pTbKc
         mGe2E3I0ZO9WSpLtebBg1aKgXFIw6lrWzezSeJqKjO5POMHtj6Hkn5ZwfxBrhCtwWNG8
         CrCtBrLqh5ZOIn+Ch2/3xIT7inR4idoOnQZ+9OacB1PXn5r79k/HIopjGqsyxpVnal9T
         aAfrNsSZMvP/SH51d+a4CKXMx6lXqHqjsjsI2rGhfIdy25gi8wQu6/OwOwRE4uRpgJVO
         gfaw==
X-Forwarded-Encrypted: i=1; AL+hErEH0/ik9lhi/zRNBcAfcUJuuU9ubZtZIQGfsDlNHzuZmZ/Up+A8Ak8ZiauMSs5oH2avwS5wHKpAjxrQRmu0sgVi@lists.infradead.org
X-Gm-Message-State: AB4q+uGyIZFTthWIaCCyayGh1PLO8VW6sF2/2WUAl+2wHKVKiqM5qlkQ
	o+CTiEkpae7HH4sQWHjbVvomKI0jiBHgYVlbIFgRCuISXW9AaSK4mMW3
X-Gm-Gg: AZFdTZc1jFhvtpipGaT96Xxbr/C6MYjrvLxeX26Hjwwxvm2wd4IwrnZmnnhbT6X+hnw
	8T5gadsQ+5AOSNys7UndIQ1JG1CFCHOOXLeEyz7lS0ZJimjhgtcHgKFOwV8KdxRkUi/6sHyy6m5
	ma/m9JgGl7RwwBXr4WTZnLAAnf/q9rNi3JUVJIexx0sFERnPuQJ3OVqtMMJx6mvuS/4/fJrx8Dj
	13UkI8NhSrhrahelbMI3AnAv1cS1DbDdM5owluvhr3SxBs4gWlLd6JP27M7zn9Xlg1dOLwtb25y
	pP5SdgMiqaz2kJB9jrBaJ+vmxOYkdb1cO5j2utxw/ibGgCHldF8az6q4eQu1z27u/RzB3C9knLy
	IjoZSBLTMv2BBR/B5FuMv7oon4wkPY7nK2zf3RxXL7FXT8EvnySXXIiGMdyQYg900KuqaSa+jX7
	vYgWrjdg1a/PqsdFEFNfAh3cNtzkgj0PCF8Gkvcv65DKgpCBuegLqL2x1jqvGocJ6Kmf2Xsz53O
	49WQakZfEcHhpZWet2wOZ6B6ESj/3T//CcrRNgPtYAurVLVgU/N5cC28rfkAWtUjUsU/MRqsPCR
	PXKeYbFnlTyijtiW99ZJ7KMfI66eVVcY/Ws31LmweSEYm70P4QKu7sARE/RuOtOEOp0slRY4rn/
	sdT1DccUqXBGVPKCbIr4K6fTOSB12VaARPhwTiWl4xBpzWw==
X-Received: by 2002:a05:600c:c4ac:b0:4bd:97b3:51e6 with SMTP id 5b1f17b1804b1-4bdcf8f8c55mr29308755e9.35.1797934715910;
        Tue, 22 Dec 2026 02:18:35 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8187493sm5663068f8f.33.2026.12.22.02.18.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:18:35 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Igor Velkov <iav@iav.lv>
Cc: Yue Wang <yue.wang@Amlogic.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Hanjie Lin <hanjie.lin@amlogic.com>,
	Jingoo Han <jingoohan1@gmail.com>,
	Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	linux-pci@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 0/2] PCI: dwc: meson: Raise N_FTS and advertise the matching L0s exit latency
Date: Tue, 22 Dec 2026 10:18:33 +0000
Message-ID: <20261222101833.543058-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222-b4-pci-meson-n-fts-v3-0-5f84858b41d5@iav.lv>
References: <20261222-b4-pci-meson-n-fts-v3-0-5f84858b41d5@iav.lv>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_021838_030188_EF4DFDDC 
X-CRM114-Status: GOOD (  11.82  )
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Igor,

On 22/12/26 05:04, Igor Velkov wrote:
> Tested on one board with one endpoint, at 5 GT/s only.  I have no G12A,
> G12B or AXG board to try it on.  If you have one and see a device drop
> off the link with ASPM on, please try this series.

I tested v3 on a Khadas VIM4 (Amlogic T7), with the T7 PCIe support I
am preparing and a Samsung PM951 NVMe at 5 GT/s x1. The PM951 supports
only ASPM L1, so this does not cover the L0s case, but I see no
regression:

- PORT_AFR reads 0x1b2cff00 and GEN2_CTRL 0x000001ff. As on your SM1,
  the common clock N_FTS field (bits 23:16) stays at 44.
- The Root Port advertises an L0s exit latency of more than 4 us.
- Link up at Gen2 x1 with ASPM L1. 427 random reads with pauses, a
  1 GiB sequential read, 10 NVMe rebinds and 3 suspend cycles
  (pm_test=platform) give no error, and the AER counters stay at 0.
  Read speed is the same as before the series.

The T7 support needs its own match data, so I will rebase it on your
series and give the T7 entry the same N_FTS and latency values.

Tested-by: Lucas Tanure <tanure@linux.com> # T7 (VIM4), NVMe, ASPM L1 only

Thanks,
Lucas

