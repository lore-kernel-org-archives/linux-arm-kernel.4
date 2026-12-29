Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B8E7606A6A5
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 04:06:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=s4zwsM0l;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=CoWQymOC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7Q4GHWW5nSNno5AkBTRPjg625880fC9gKqjrxzgU1uU=; b=s4zwsM0lNLBlX0
	YvW4IjUDGeTPaOUAK4orFbbmpOH1j39yMZ75yDzGG4A/In5ldDaSkRIgLPD1q3b44+MDia6vg056u
	BmTq4tYwAcI4egN2buVcWOL0OSMQwMBSs7Ah5wpbUHDSMMipWbJ9Wv+3xo2gFNoc/t+LIwfhnpLGZ
	+QDDCaNDLmhnqEj+El79MYM3Ghr8z9Vk4EL2+GpGasZzmQEdff4xXFIczFjakjRp6FkRO7GBfAXQ8
	5TRcLtYJAqKcdBrxDoMAiJYt+gLnIJPRCtHCVCibsWAtCULDCwomt9Ly0D3ZRkcf2J3F5dOIinofR
	S5tsuMSXCXqNzb7wL3Mg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiOU1-00000003Ny6-0suO;
	Tue, 29 Dec 2026 04:06:45 +0000
Received: from mail-dl1-x1261.google.com ([2607:f8b0:4864:20::1261])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiOTy-00000003NxC-3QSq
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 04:06:44 +0000
Received: by mail-dl1-x1261.google.com with SMTP id a92af1059eb24-15ea896ddc8so7062230c88.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 20:06:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798517202; x=1799122002;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7Q4GHWW5nSNno5AkBTRPjg625880fC9gKqjrxzgU1uU=;
        b=MFBQ2zgC/nadHQr+JAsK7KcUbY2nvy0y6pYc2g1on1jFce9SEm52HYjCzsuo9kTxp8
         cJQEJCzvmPV84nhf6G3rGx+GBkWd7g4YPai99U5ucEH5Ut5wumMyMZIH6rneCidgG80e
         m2cVjrdc6Hp055kqEZXAP8AL09a1RnFN5KNtPgGz7GCHHYsqlbyDKXj7ozgAB+fue+6n
         FbggrwmoMg0IVgIJiWVFtQ6Oa3gyMc5+oSUMgaMZoF+10cTzl6Am6ah884xuY+2LihtT
         EVCzVhRE9XK8EoT3aj94xouZIwC7xmt8zkEvaSB3mvLOBWzzIB0jTD5Ry4/ryBEDdmj6
         EQ7g==
X-Forwarded-Encrypted: i=1; AL+hErGYomW2fyZfdY4Ywn79c1wpihWtUw7Ege/9UIJoROrWmthUAb53qyN13v3SdCYcCW+KrQXFL/3eP8xQz+gcleOm@lists.infradead.org
X-Gm-Message-State: AB4q+uEOLtu1Aw0E4YrqMoWHCGRpgqh9oNEmduu4N3fqB2r3U3Kryq0s
	PmBD/7awbKCww17bmxdUi+ygP8iiIK8kTUHtRsG7XVYixnXHKMXMjNJ1I9pXjdpTBscgqZ76w7B
	3A52iWtxqMEoq4Mh0dFnhMfukJZDENX7dOEmRNvVcRr7OWBiQ1dAiu+awk/obxn1SDTLgyUsDNp
	6r7OKRWmx8qiZLUcZptFGkU5WOQwBz7C060DozCvH/fW/MWz57y1LrUxRxOSMEf0bnQ+hvkrm47
	1KSUS//C+VzjkSvKY1mhv1HKJz+e3bbEkE=
X-Gm-Gg: AZFdTZdV/W5CoX6/OPxWi1mHeaoh5y/OfaP8/k4kpTIyEyx3MBOYD/GUtLnj9cimqO7
	o02wZpdKhRDnu4/05nm0cB+I1xNN1wO9z5bPCHvgtpCQr6sYwKDuMooPtHSNNSawFSC34aklPBp
	041La+25BbkM4w07uLcvOKQk8uyaCt/pLZnW+fQmuvVFuAalEAbZWF5Jchn9MZv684Df1bpppdk
	x7PvX0mump+qVtuevbfzg+J3js5DiRgc1A0udOqw6dpLpdwdA6I/DSQLYTLkBC2cMaRxvtp7gUP
	rpvwHvW9loKGWpLOH2ddq+X6kgKQRkxwbwlWZKNrsD1BWHkKA2L993fb7IeliJLmUkI+SqR8QrA
	VQ+y1Wa+spXOdYgJEsP4ulTuzO0kmecRroQQjcHmF3ogx3Fco6eE+SnxfF4YOJAZGluJJiWZ3+V
	JxdV6Fiihxq0Xy+LV5y3YTLbUZ6P4+gY+EDDZ2LpArxzGbjL7oAyM1jw==
X-Received: by 2002:a05:7023:a5c:10b0:1b3:ac53:da84 with SMTP id a92af1059eb24-1c9b90fc70dmr20828729c88.32.1798517201737;
        Mon, 28 Dec 2026 20:06:41 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id a92af1059eb24-1c15deaea57sm989680c88.14.2026.12.28.20.06.41
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 28 Dec 2026 20:06:41 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-92655275c73so83239156d6.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 20:06:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798517200; x=1799122000; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7Q4GHWW5nSNno5AkBTRPjg625880fC9gKqjrxzgU1uU=;
        b=CoWQymOCg6N5J9O8KyLXUow0+sdaeL5VFaeeiUbp04Mtwt6p0ByKpHGFSCbaucQnY7
         j3lKz2U+LTqkpFXPsh8LFpkefcvlcWjxtxO5uE4Ew3kkzuNCjSbRIn9cPSJwfjx9xK4w
         35TqFuSBTlyuMXXhEo9rBzmeoBYTLw6RpyaSw=
X-Forwarded-Encrypted: i=1; AL+hErHe3HoWSXwACtQhuWTqHoHaAOQGkuhRFT6NJO7D+6N7/zT3x/hHVmpMCWW4r9whz5JdxwJMYzjjWrN/LvSz/L56@lists.infradead.org
X-Received: by 2002:ad4:5f4c:0:b0:924:9f1e:1438 with SMTP id 6a1803df08f44-9249fc97e40mr386778456d6.21.1798517200493;
        Mon, 28 Dec 2026 20:06:40 -0800 (PST)
X-Received: by 2002:ad4:5f4c:0:b0:924:9f1e:1438 with SMTP id 6a1803df08f44-9249fc97e40mr386778146d6.21.1798517200081;
        Mon, 28 Dec 2026 20:06:40 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246edc5bc8sm246879936d6.6.2026.12.28.20.06.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:06:39 -0800 (PST)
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
Subject: Re: [PATCH v2 2/2] arm64: dts: broadcom: bcm2712: rpi-5: Make Bluetooth address unique
Date: Mon, 28 Dec 2026 20:06:36 -0800
Message-ID: <20261229040636.3480591-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261223-rpi5-wifi-bt-address-v2-2-59039f70c480@gmail.com>
References: <20261223-rpi5-wifi-bt-address-v2-0-59039f70c480@gmail.com> <20261223-rpi5-wifi-bt-address-v2-2-59039f70c480@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_200642_859523_0C4C7D12 
X-CRM114-Status: GOOD (  14.02  )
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

On Wed, 23 Dec 2026 15:49:07 -0800, Will Martindale via B4 Relay <devnull+wmartindale.gmail.com@kernel.org> wrote:
> From: Will Martindale <wmartindale@gmail.com>
> 
> Since commit e0658261d1d2 ("Bluetooth: btbcm: Add default address for
> BCM4345C0") the kernel no longer uses the controller's default address,
> which is the same on every board, and without an address from the
> device tree BlueZ lists no controller on the Raspberry Pi 5.
> 
> The bootloader passes the board's own address in local-bd-address, but
> only fills in a property that is already there, in the node that the
> unnumbered bluetooth alias points to (it does not follow bluetooth0).
> The property was in the first posting of this node [1] and was dropped
> in review.
> 
> Link: https://lore.kernel.org/all/20240731062814.215833-8-iivanov@suse.de/ [1]
> Fixes: e0658261d1d2 ("Bluetooth: btbcm: Add default address for BCM4345C0")
> Tested-by: Luciano Nery <luciano@lucianonery.dev>
> Signed-off-by: Will Martindale <wmartindale@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree-arm64/fixes, thanks!
--
Florian

