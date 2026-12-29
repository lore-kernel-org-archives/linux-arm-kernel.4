Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28EA6606A69D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 04:06:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SIexcfX7;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=hg/l2+6G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=sPf+AvTDNNkizrrWE54r2GkiOi4bAHaMdOYkSlk0wwA=; b=SIexcfX7deF3a1
	y4uc2hGf9+l32NJ/vQiwDjCHj3djPN7/asDIKDKaFbnJ+ykyNE6fA+leOukPQP0BQHWPhleud3XhD
	fxwhkYUNbEdtINFHaQmyyLrUYB4gj4rEoOI8MYfEpHnLkg3HRR4Vu+8GNGU1GxYfhZjSptl/zG33y
	ZL+ABRDa6rjMQckkQRCtVo6Rqs9yPeCPsauUvgJsOznwu6arpEtkmRf+0bHxUN8mhgAh0/AzPZj+l
	U+a7PJeGTkZ1tkw28PPZsOLax3Yz1pJoBAgdvEu1vNyughcXdu307FcjYFipVZb6r7yHKRpB02TOs
	05uo0dIE02gOqHrE875Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiOTe-00000003Nuf-0AoA;
	Tue, 29 Dec 2026 04:06:22 +0000
Received: from mail-oo1-xc61.google.com ([2607:f8b0:4864:20::c61])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiOTa-00000003Nty-3orW
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 04:06:20 +0000
Received: by mail-oo1-xc61.google.com with SMTP id 006d021491bc7-702fd86d674so7086021eaf.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 20:06:18 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798517178; x=1799121978;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sPf+AvTDNNkizrrWE54r2GkiOi4bAHaMdOYkSlk0wwA=;
        b=hxv9D8McFCDqGidzD/aDUVFHLZRhqXql2lfegmgwca9Y2Hwa5yAS+80kUS3xlljyHH
         bTZOze00r+Q6bBsIx+4VYMGlIHh1Wt0OHDVl7jzVLLs9us6e4BjQkIa9rvqQN59Fh4iV
         oAtlt+rim3bSUGvVYvxZ3k6L+rvrbCSh8Cuf3xHK7KvSj0Grn+ZLpaPQCA3umcVfigoJ
         iwXewYPXjzddk5RO33TrwTL59leBosgUXTGT8YCgHZVBocLXdbHqfoGUJwI+6pV8P7Fl
         9B+hnFe2A8YOJkJ+KZOs9/ifTP4QfbreO9OtiU1I4W9eD/qmYrTKKoXGNjzuWulgedvR
         lPDw==
X-Forwarded-Encrypted: i=1; AL+hErGwpETJiYSkoctWzNNYfvqmM1vpkJanXLYGHgIX8uEK7lHymB8BVYVrg99mFs2m5eLkcAgbvYjO+TWh5Ju54cen@lists.infradead.org
X-Gm-Message-State: AB4q+uGXg6GWY0BfDrMlldT85oXdZ5txlo+TxNiUilsBiguVc8S1GGci
	teBpa2HxrNpKRwkoHivFoxwjxGzHGEhqeJ28wW+4DJR9S6asO6OK9Vkl/40pwQXIOyoq1nZwgFo
	GO6tZQmfmqtOnWMbupegPWMnwIYiFm6rJR7GkALtdzRIz4nSXFtpa6scqWFz5L7BV8OUavL0iqs
	v23FPDYOXd6PoTbzcWMrv4V5i5RwojeE8ldis9kgxbAI8EE2IsLSTos0I371NRx7zcibNbLhAOe
	mNBWHNR7xCDM1cxi58bzzaeAsMT9KYZsRE=
X-Gm-Gg: AZFdTZesxx4DKO1fOwhxckq0ntx1qRF63fdwJIYnjaI4SkA+px1NS2RA9Li/K8pMjmA
	ODXxy6VRwIbz51vCMqTLjh9JDTZkkej5mNNQOVKW85TfnfExFGq4ARsknsLSfGmMHx066akAcaA
	30ViIEm+B9PHwLqYuJecdcY7qb+r+eajfv9K1sWoItS6cdVlhp/2maYLQV5ZCYmjVtFDYhYTXbg
	pZmQInnmeaNaMkhW8Yrzh0ozJx4RC3A96kpjcNvp0jF2BFDnLf6GHR8P/oYrLzaDqH0AsRwG7OC
	Yw1YII+cJZV0G0pePC0yg43tnGUXvCp/dluN7hi1daRFsuOJoX2d1zpWwXBzT7um3B0SY1+vcoO
	AxrnBKswdUUV+sZpY76S+5JYNKkLt8Uekf8CrWIj8mub5TQBaULrTaEF2Sc2/krIa5K/zit6vZ6
	+GcgxOGv0m0qtq/FSVGWt8mhLSgzbr/UeG754WU9PtJzD82cuOrYI=
X-Received: by 2002:a05:6820:1692:b0:745:f54b:f30e with SMTP id 006d021491bc7-745f54c0823mr10863100eaf.33.1798517177830;
        Mon, 28 Dec 2026 20:06:17 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 006d021491bc7-72e67ef9445sm651401eaf.25.2026.12.28.20.06.16
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 28 Dec 2026 20:06:17 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9541f7a9888so784296785a.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 20:06:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798517176; x=1799121976; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sPf+AvTDNNkizrrWE54r2GkiOi4bAHaMdOYkSlk0wwA=;
        b=hg/l2+6GQScmpNMcysmWyxjh6mUDM3JHnDjM363zBcay+VwB2DBqj+OgsaHvJ3nP5J
         kXdb7eSPRpP6UBt5T9rb1/pUAnSKz3iCr2/QwN5bo+S5/EervxOUfkmtvgFP1s8KQFvP
         +8gkZORnmLUkRvnI6gLD3at1cv0uesKO+XlAA=
X-Forwarded-Encrypted: i=1; AL+hErEH+rpkGSzFYy4rci9cJmp1F9Fdy7cZcT54JUcmSLidKIMNgLjqIPlENjRh2LF7OSF8e9rmJ5DxX0GHzeqWiY02@lists.infradead.org
X-Received: by 2002:a05:620a:29c2:b0:94c:b58f:1cb6 with SMTP id af79cd13be357-95629a30f56mr3962501385a.4.1798517176038;
        Mon, 28 Dec 2026 20:06:16 -0800 (PST)
X-Received: by 2002:a05:620a:29c2:b0:94c:b58f:1cb6 with SMTP id af79cd13be357-95629a30f56mr3962498285a.4.1798517175559;
        Mon, 28 Dec 2026 20:06:15 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-953725c0feasm2066988485a.38.2026.12.28.20.06.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:06:14 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: bcm-kernel-feedback-list@broadcom.com,
	Will Martindale via B4 Relay <devnull+wmartindale.gmail.com@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	devicetree@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	Stefan Wahren <wahrenst@gmx.net>,
	"Ivan T. Ivanov" <iivanov@suse.de>,
	Andrea della Porta <andrea.porta@suse.com>,
	Stanimir Varbanov <svarbanov@suse.de>,
	Peter Robinson <pbrobinson@gmail.com>,
	Phil Elwell <phil@raspberrypi.com>,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	linux-kernel@vger.kernel.org,
	Luciano Nery <luciano@lucianonery.dev>,
	Simon Mikuda <simon.mikuda@streamunlimited.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	linux-bluetooth@vger.kernel.org,
	Will Martindale <wmartindale@gmail.com>
Subject: Re: [PATCH v2 1/2] arm64: dts: broadcom: bcm2712: rpi-5: Make Wifi MAC address unique
Date: Mon, 28 Dec 2026 20:06:11 -0800
Message-ID: <20261229040612.3480376-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261223-rpi5-wifi-bt-address-v2-1-59039f70c480@gmail.com>
References: <20261223-rpi5-wifi-bt-address-v2-0-59039f70c480@gmail.com> <20261223-rpi5-wifi-bt-address-v2-1-59039f70c480@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_200618_946325_D5BAE437 
X-CRM114-Status: GOOD (  11.92  )
X-Spam-Score: -3.4 (---)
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Florian Fainelli <f.fainelli@gmail.com>

On Wed, 23 Dec 2026 15:49:06 -0800, Will Martindale via B4 Relay <devnull+wmartindale.gmail.com@kernel.org> wrote:
> From: Will Martindale <wmartindale@gmail.com>
> 
> Every Raspberry Pi 5 comes up with the same Wi-Fi MAC address,
> b8:27:eb:74:f2:6c, from the NVRAM file in linux-firmware.
> 
> The bootloader passes the board's own address in local-mac-address,
> but only fills in a property that is already there, in the node that
> the wifi0 alias points to. The property was in the first posting of
> this node [1] and was dropped in review.
> 
> Link: https://lore.kernel.org/all/20240731062814.215833-7-iivanov@suse.de/ [1]
> Fixes: 55ec7b1b9726 ("arm64: dts: broadcom: bcm2712: Add second SDHCI controller node")
> Tested-by: Luciano Nery <luciano@lucianonery.dev>
> Signed-off-by: Will Martindale <wmartindale@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree-arm64/fixes, thanks!
--
Florian

