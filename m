Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 578F2606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  1 Jan 2027 19:16:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xrnKnlZ/;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YJISllRE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dZ1uzuJCNUmLRKrHTNfTTe0ToHie4psltshoNzf9+a4=; b=xrnKnlZ/uody2Y
	FpOvDhxaZRs+nyKoWHRAc1B6wpeqGwvPC67J2jZ9lg/VT+0Ni8veTck9fgidVZrTJQb+SvNqhC1P4
	AaJJYNwOCtDg5fwCUvuHa4uWMjRCQKflMf1yOXj+8+G6TlTT9OtVFsJCXK4wwxQIm28FKf5W/RrzY
	gDbtae6gxDhfoOfkrbUEVrTTk5Ke0QJOpP6dUY4tG6dzwEni9aKdk2QgPD/Xka3nnRoHBQFYe66VV
	IDHiA6GwXjg3Lkp+Qi/pHOlom2dR4H4nn+D8TuQXIGCoeaAtETo4u+FEFBC20//ojWAjEPMSvMbQD
	+srzxLOnvt5186EfoFaw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xji65-00000001ph5-3SyI;
	Fri, 01 Jan 2027 19:15:29 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xji62-00000001pgz-24w6
	for linux-arm-kernel@lists.infradead.org;
	Fri, 01 Jan 2027 19:15:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id ABA1040A66;
	Fri,  1 Jan 2027 19:15:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FFB11F000C4;
	Fri,  1 Jan 2027 19:15:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798830925;
	bh=dZ1uzuJCNUmLRKrHTNfTTe0ToHie4psltshoNzf9+a4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=YJISllREvhSviSP6eQAOL+0fU8Eog1CgSKWSjvqaFt8ABvj4qYNx9gAc0Mfx88Nyk
	 X3LXRLeMOTP+CDBDJFvMD3wu9fEPR5bvyuI3TGlVnYdkocFRJul6sLsczqy1m8zB8x
	 QDX4uFWRwQtgmDvgfjPN8cHthYiQihdaRC+3At7Z5ptNU8uPqciNtN5vXFNmc/y8Oo
	 trfqYMnwpvDozW/+iGu6juA0DRPEgJjPfjJp26MO/Zd3hEuRDTAWRAocfD/CsRF/of
	 thpNe27XwELA9jqm51BAkeTaZrFXHbTnJzYn3JOe4JMUYGZ/Dm51g4OqUVTV9WePJi
	 wB6os8Hx9Qr5A==
Message-ID: <b0aa6a19-a4d0-40db-9937-81083dd6f789@kernel.org>
Date: Fri, 1 Jan 2027 20:12:57 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] Bluetooth: hci_bcm4377: fix completion ordering issue
To: Anisse Astier <anisse@astier.eu>, Janne Grunau <j@jannau.net>,
 Neal Gompa <neal@gompa.dev>, Marcel Holtmann <marcel@holtmann.org>,
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>, asahi@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-bluetooth@vger.kernel.org
References: <20270101162702.167482-1-anisse@astier.eu>
Content-Language: en-US
From: Sven Peter <sven@kernel.org>
In-Reply-To: <20270101162702.167482-1-anisse@astier.eu>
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



On 01.01.27 17:27, Anisse Astier wrote:
> Update fields before waking any potential thread that will read them,
> and could (very unlikely) read a stale value.
> 
> This ordering issue was found through review of the surrounding code; I
> did not trigger it in practice.
> 
> Looking a bit more at the history of the code, it evolved before
> submission, and initially the cached values were only for the interrupt
> handler, so ordering had no impact. Then they were also used elsewhere
> in the code to prevent costly MMIO reads, and that introduced a
> potential race.
> 
> Fixes: 8a06127602de ("Bluetooth: hci_bcm4377: Add new driver for BCM4377 PCIe boards")
> Signed-off-by: Anisse Astier <anisse@astier.eu>
> ---

Reviewed-by: Sven Peter <sven@kernel.org>


Thanks,


Sven



