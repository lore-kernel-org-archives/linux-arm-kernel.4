Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19598606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 12:41:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=i+bbO0vF;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kHbqafft
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=lCibmgNPTCs/OoljZYpZWHJGxC6QUrmNNHkyz3UVegI=; b=i+bbO0vFnw7N5Y
	TY8fwIWxRrz6/8WFzWG9FjglGFgqTv2RTxVRG18QVSxNKOxXRDuQBvVGR0ZalW+bzPcXRl76GYMFU
	W6IP4lYBudaBQKIfZkbILy3XwSIgPraxQSidvFPI3DeM62RS/V6Ngzedmpn5DfgDCkSS7NDtacJ0m
	HcgDTpN5vnL6ZVHaaXr3WuuYGaXcIRuFscEgvpG+050z0WjQMDQW/lGipQcHCuK7qaxFstkttzlMp
	+2mI+JzM6oi/JgNo9H76CDJyOq1LU+WzLDdP1NWyTWQoGfrjefNWJB4naSYRdsUZcrWnwtvDypu5a
	GWVcYLm/kEBdg9fjtlOw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjyPs-00000002Vi5-1WG2;
	Sat, 02 Jan 2027 12:41:00 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjyPr-00000002Vhz-1oem
	for linux-arm-kernel@lists.infradead.org;
	Sat, 02 Jan 2027 12:40:59 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E9F4442A5F;
	Sat,  2 Jan 2027 12:40:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DAAE1F000C4;
	Sat,  2 Jan 2027 12:40:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798893658;
	bh=lCibmgNPTCs/OoljZYpZWHJGxC6QUrmNNHkyz3UVegI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=kHbqafftSsACPoPd/eKQwqKJh1g89GsZ78BmeM/+5XTEp6Bl4pzp/QY5ECj0/r03p
	 haxnliCp2bom77HdDrxIp3SedtX1R/TL75x0bNzD7HYc0jZ399ERUXW+NCKEl89vhU
	 Egi5Ku1j+s00Sq5UqicMjjIQS4hhxFF6M1XhIiSqxce24yY+mVVYIxesHYeTgBIAHb
	 C6mNEbILO42PYOq8QnBFKcC3iWTt0GMng1ajHGd8iL9oTex3zfiyxjwmRujeofI+nA
	 o7IRdy7wpboyKJb4y9Zsxg05QHOZXi3dMsvvVCDbGwjRAusKtEP9T/Lv9oV1tqvEdl
	 9ZR6iq9M2UvzQ==
Message-ID: <28ba115a-4665-4c61-8ec9-30af8e723a14@kernel.org>
Date: Sat, 2 Jan 2027 13:40:54 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] power: supply: macsmc-power: fix unit of charge
 counter
To: Anisse Astier <anisse@astier.eu>, Janne Grunau <j@jannau.net>,
 Neal Gompa <neal@gompa.dev>, Sebastian Reichel <sre@kernel.org>,
 Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Cc: Satya Benson <satya@benson.earth>, stable@vger.kernel.org,
 asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 linux-pm@vger.kernel.org
References: <20270102110544.354762-1-anisse@astier.eu>
Content-Language: en-US
From: Sven Peter <sven@kernel.org>
In-Reply-To: <20270102110544.354762-1-anisse@astier.eu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-8.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 02.01.27 12:05, Anisse Astier wrote:
> This unit seems to be in mA*s and not uAh, as it should be in kernel
> uapi.
> 
> This can be seen easily with a simple test:
> 
>      cat /sys/class/power_supply/macsmc-battery/{capacity,charge_counter}
> 
> With 70 minutes of discharge (sleeping, mostly), I lose about 2% of
> battery capacity, and charge_counter reduces by "333170"; if it were
> uAh, it would mean I have a ~16Ah battery, while the current charge_full
> of my battery is 4.2Ah. As mA*s, I get an estimated battery size of
> 4.6Ah instead (FYI: design size 5.1 Ah according to charge_full_design).
> 
> On a charge cycle of 10 minutes, I see capacity increasing by 10% and
> "charge_counter" by "1591643"; and I get the same result: ~15.9Ah
> battery as uAh, and ~4.4Ah as mA*s.
> 
> After this patch, the reported unit is now coherent with document kernel
> uapi.
> 
> Fixes: 8a06127602de ("Bluetooth: hci_bcm4377: Add new driver for BCM4377 PCIe boards")

Pretty sure that Fixes tag is a copy/paste error ;)


Sven



