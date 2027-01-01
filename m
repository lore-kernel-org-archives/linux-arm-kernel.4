Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDD38606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  1 Jan 2027 13:44:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=B3PZ/QhW;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ijbwhvL3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wHMjX9ruMnh5UHl+lB8lErWg5TxlxCnOb1Gu47U7Gn4=; b=B3PZ/QhWnmZTKk
	NN1Vm86bUAiNBZdHyxG8ceXHOnvb9OW8u4F+5TYxgas5JrusBzwnTU2FNkxXhzNpeeq17C/X0Rs7C
	xRmOBgdMXYzw5Z0Ihmfki8PvJ4Srx55KOZ1BHFX0rPqaTVmCDmnUGFDK2eI6GxMQBT99AkuM+JPxp
	yJH/ZDMXf1laEG1W+20SOJAsoWuEtfdbInyMHpKR9p05rFbjElINDHMiPTfC2zQiqRITjhNXol/rz
	KiNf0+6+ncYuL29jPjiyYjieVlJpEaWshYpHlZHTeCfK7j1pOxtXBi/zI7oUyKCharkMBQd/AE0eJ
	ZKHY4cj4HMDDWFQH5UQw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjcvb-00000001XiP-3oJi;
	Fri, 01 Jan 2027 13:44:19 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjcva-00000001XiJ-26DS
	for linux-arm-kernel@lists.infradead.org;
	Fri, 01 Jan 2027 13:44:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F098D4043D;
	Fri,  1 Jan 2027 13:44:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30E0B1F000C4;
	Fri,  1 Jan 2027 13:44:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798811057;
	bh=wHMjX9ruMnh5UHl+lB8lErWg5TxlxCnOb1Gu47U7Gn4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ijbwhvL3HSWesxLEkfh50wg+jSSFkmOu2f5+TtYGEvnYPkzTU2PgY0TGic1cLrYRE
	 rcWUaqea5xKRuAz4zTz/H1TtP7zpGLrygDE18CsVLi8gsAG3JLTIDs2/oHRJMsD+tW
	 nf5/8V4yOCIg1EgCiv1Q1gfo+p/TC2k1AWn3skDX4aRGn3NJl4bb6IB1w63UQT7EfK
	 fvdCdwIrXOQ9n5m2ZwXGtOfmCwKJKSyWTR5rcRgofNdbJopb2AyVV2a9jyiSodpB+Z
	 o56KOXGjjUvIOwY0+6HOciW3X6xjiztaCRacnTJVVlXMjUg0j+vsFvaPaSLCyw84ff
	 GjEjpa94hC9fA==
Message-ID: <87c2d395-0bc5-4ef9-9845-3b49af159fef@kernel.org>
Date: Fri, 1 Jan 2027 14:44:14 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] power: supply: macsmc-power: fix unit of charge
 counter
To: Anisse Astier <anisse@astier.eu>, Janne Grunau <j@jannau.net>,
 Neal Gompa <neal@gompa.dev>, Sebastian Reichel <sre@kernel.org>
Cc: Satya Benson <satya@benson.earth>, asahi@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-pm@vger.kernel.org
References: <20261231144217.67479-1-anisse@astier.eu>
 <20261231171324.9615-1-anisse@astier.eu>
Content-Language: en-US
From: Sven Peter <sven@kernel.org>
In-Reply-To: <20261231171324.9615-1-anisse@astier.eu>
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
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 31.12.26 18:13, Anisse Astier wrote:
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
> Signed-off-by: Anisse Astier <anisse@astier.eu>
> ---

I'd add a Fixes tag here + CC stable.
Otherwise,

Reviewed-by: Sven Peter <sven@kernel.org>


Sven



