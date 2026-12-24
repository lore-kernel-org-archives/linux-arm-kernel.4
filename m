Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81376606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 11:18:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=E19dj5wF;
	dkim=pass (2048-bit key, unprotected) header.d=gmx.net header.i=wahrenst@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=pDuiR4SA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=uEpyzecYlAvnh/RZxf3X+rRNZWcyV6O2jQgniLh71Qg=; b=E19dj5wFIUJqn6
	GgdKLn9o8cshIcQO6qB1XuUF1QhMEnUlxsCNlq6Ev284ysRVnrlZ6oEEW+8r39oLZRjJcOE4fJLUK
	QFr+iEzQyErcoNH8KERfBbXBpAdlronWhsVXoNn40klRzilVY/fF2hDl/XFGafAf6eKPvmBPZsxOp
	RFgwZnif/HQscNi4TbRx3wQBn8gxpuqaGRWSGgFvbwoV1EvJzKK41VRO3RMiUkkpt2GmYPaEJ52dt
	mnV+a5Yk9HhbCgkEulFNinqY+ebGxkrWUCeLlFUsVZKbfqh4hmCc73fzlhRtq0GD1TC/ky5W7soxr
	EiPek/IvTctBh2rRrouQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xggq3-0000000ExfK-3sW1;
	Thu, 24 Dec 2026 11:18:27 +0000
Received: from mout.gmx.net ([212.227.15.15])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xggpz-0000000Exem-3AHr
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 11:18:25 +0000
DKIM2-Signature: i=1; m=1; t=1798111100;
 mf=PHdhaHJlbnN0QGdteC5uZXQ+;
 rt=PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
 d=gmx.net;
 s=s31663417:rsa-sha256:OFwOhcl+J4AMWJKbhRU/oh21BzAd
   VW8/QBzl6QiBNGs+54Df6I0YzbjanDtLdEpZDiT/9IBaCfXma9Dy82s1qNATrIezoq7ongsvuG4
   xoecNnlGQSZGYfwXEffSOtB5WTsrWncUiIpF1lkE9Bj4yXtvuy1gSILxL8kQdcE/i0QLY+Y3y1I
   rcuMPX1o5V/zcqth9TaD1VyiILXy894tQM+zGY3uzGXfUPrm0Na3s4QcF7pyVG4dtvrTKVAomfN
   UkNnFTEhrifhlJMxu+jtJGKVjL+0O3+nqV9JACIglESgJbqvttzpBsYSy2O/2dGkO9l+MYUXZo+
   Bq8xSOQftu0iGg==;
Message-Instance: m=1;
 h=sha256:
   bhDWwM5NjZZCOG1vt9OQsxFlaGnBxgzDQR/WkCiORdM=:
   uEpyzecYlAvnh/RZxf3X+rRNZWcyV6O2jQgniLh71Qg=,
  sha512:
   0i1SFmhcq4U21QIxdd5CRS2iFyL9UuoUe6ERJQjY06fw4bEppX0qhSwjXNSBlCVi/Ebdffq4Sm7U5Q7bea4Rqg==:
   wdUdYiPyut8Qt9F+DtzmeGjJmgF601vujUWtq+DRb1shlLwF7r+GHlyXR1KgTKUOnPdyFMMDck8RPjLZ0vPouw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
	s=s31663417; t=1798111098; x=1798715898; i=wahrenst@gmx.net;
	bh=uEpyzecYlAvnh/RZxf3X+rRNZWcyV6O2jQgniLh71Qg=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=pDuiR4SAxPw+D7c7nK/EN1X1t5qjBbO18FB2oAVQQ4fpfFo0nXJNzUPipGbDcHjB
	 gGkcePS4B2kkxhPzTs3/RM59NXQRZSTvrhznRxKlb4aJhogN4iCm11uKz0fX/+A/T
	 pxoG10yf4SCAxYOMucFjQ0EAsy4XpGzEXVMrh6ucLZ8IXRPucsDxQYuD4oiIrQp2C
	 mMW9EiqFn4Uv5U10vgjUJEKEmpHRxkfmYctXCOCQBkk/HbZjYGs+uf8AGMpWFD6Bu
	 yN8AAYpfNjXT3UzTK5pJKZm/+WCzTknZ/gQQF0x+Du3j8qXyBw48tE/wWj6JI9Z4a
	 /DU1NbkAAbebPQqTOg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MgNcz-1yHdsU3171-00emEj; Thu, 24
 Dec 2026 12:18:17 +0100
Message-ID: <bf163a88-3c5a-415f-b854-41619d0e4f73@gmx.net>
Date: Thu, 24 Dec 2026 12:18:16 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/2] arm64: dts: broadcom: bcm2712: rpi-5: Make Wifi
 MAC address unique
To: wmartindale@gmail.com, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Florian Fainelli <florian.fainelli@broadcom.com>,
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>
Cc: devicetree@vger.kernel.org, linux-rpi-kernel@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, "Ivan T. Ivanov" <iivanov@suse.de>,
 Andrea della Porta <andrea.porta@suse.com>,
 Stanimir Varbanov <svarbanov@suse.de>, Peter Robinson
 <pbrobinson@gmail.com>, Phil Elwell <phil@raspberrypi.com>,
 Dave Stevenson <dave.stevenson@raspberrypi.com>,
 linux-kernel@vger.kernel.org, Luciano Nery <luciano@lucianonery.dev>,
 Simon Mikuda <simon.mikuda@streamunlimited.com>,
 Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
 linux-bluetooth@vger.kernel.org
References: <20261223-rpi5-wifi-bt-address-v2-0-59039f70c480@gmail.com>
 <20261223-rpi5-wifi-bt-address-v2-1-59039f70c480@gmail.com>
Content-Language: en-US
From: Stefan Wahren <wahrenst@gmx.net>
Autocrypt: addr=wahrenst@gmx.net; keydata=
 xjMEZ1dOJBYJKwYBBAHaRw8BAQdA7H2MMG3q8FV7kAPko5vOAeaa4UA1I0hMgga1j5iYTTvN
 IFN0ZWZhbiBXYWhyZW4gPHdhaHJlbnN0QGdteC5uZXQ+wo8EExYIADcWIQT3FXg+ApsOhPDN
 NNFuwvLLwiAwigUCZ1dOJAUJB4TOAAIbAwQLCQgHBRUICQoLBRYCAwEAAAoJEG7C8svCIDCK
 JQ4BAP4Y9uuHAxbAhHSQf6UZ+hl5BDznsZVBJvH8cZe2dSZ6AQCNgoc1Lxw1tvPscuC1Jd1C
 TZomrGfQI47OiiJ3vGktBc44BGdXTiQSCisGAQQBl1UBBQEBB0B5M0B2E2XxySUQhU6emMYx
 f5QR/BrEK0hs3bLT6Hb9WgMBCAfCfgQYFggAJhYhBPcVeD4Cmw6E8M000W7C8svCIDCKBQJn
 V04kBQkHhM4AAhsMAAoJEG7C8svCIDCKJxoA/i+kqD5bphZEucrJHw77ujnOQbiKY2rLb0pE
 aHMQoiECAQDVbj827W1Yai/0XEABIr8Ci6a+/qZ8Vz6MZzL5GJosAA==
In-Reply-To: <20261223-rpi5-wifi-bt-address-v2-1-59039f70c480@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Provags-ID: V03:K1:yYEqo7FoQQ+n13odHyyRnqea+1wUSioh2SgW3Qim/d/FRY6zN1p
 zcSP+HxdxAEZmZZekHfYNKCETuGfO3YfxwIVYgsQW8thUYjFhSX+mpY7OK9sXIJP2X0ZM+D
 7DjonWMg//TyfZ6dXxaAhR1bvGdOW6mLHxb9B8WHlQd3IcPUnlPQWDhrXE78gL+Km71FRwv
 EtC8+1wIw+nTTkO9bWYxQ==
UI-OutboundReport: notjunk:1;M01:P0:HKl2z3/lgAI=;3AoVLK/rT/Rf9x18HXNWhxcT7Qm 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
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_031824_392310_0CFEF05E 
X-CRM114-Status: UNSURE (   8.87  )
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
X-Spam-Status: No, score=-9.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 24.12.26 um 00:49 schrieb Will Martindale via B4 Relay:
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
Reviewed-by: Stefan Wahren <wahrenst@gmx.net>

Thanks

