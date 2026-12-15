Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C19F606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 09:56:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MCREUH4k;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KiA0Evy+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kQvF2rLyPUFewAMU4gtrCQYkQPbNLXOKv17ehHQ+Tkc=; b=MCREUH4kchIhtH
	4CZjv8XJ9ctFQEEVKLmgExQfrgMN5SQuw9Yy1aO608xPwobo9HZ2fDPRqkOnvIu2zbNMfDRB83Rlt
	HKccGVcJIrgZJBZZw3LMu4+l9bBalYk7NvwDq/V90cg/E6tEsVj0Bl6bj0WvAHVi+eShRRWxSQ95J
	jxS65cL1kmHecxBYNNoX8bR2tinNiNLls4/1lMtrxrU6GvTM4QKSoP1qi97ye9us8p9SdBHiuEwOB
	ZcAl5lQjz1ZkCnxhxJaaZzzDiukZl0mOxnB2PxrdPWCBFb/o1dm+cezSxfK57U/FrjyXWhVRQj8K8
	v4xP0JlYPnk8lrhUWvkQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPH6-0000000A5Qo-0wZY;
	Tue, 15 Dec 2026 09:56:48 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPH4-0000000A5QG-2g4G
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 09:56:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 10D13429D5;
	Tue, 15 Dec 2026 09:56:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3977D1F01564;
	Tue, 15 Dec 2026 09:56:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797328605;
	bh=kQvF2rLyPUFewAMU4gtrCQYkQPbNLXOKv17ehHQ+Tkc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=KiA0Evy+JgBeVvfLplOn2asDE6Ez5IXSERjayl/vuY8vG8kQIpFxMXj8LhWjH8IDY
	 QTRXEBC5iS22S4PBvICvXXhnYIhiCRNwIcBA+DEB2GKAVlkNpsAzGNBl0L4m5Rj2pD
	 Qgh213SAnIUFP/vvT7Ypy8lLY5NRLm7nZbai9sj1JLEKO6VkGWtSIy5fX455OpY4/C
	 9oG8MrQo7kxQ+OT7bNIjIQIEayMLjLtM+l/o9BTznkMBpNaSqdWn9FxkqmMLT+5xML
	 VmSq0fcG4iF6Gz8SEkTkx+eBx/Gy7C3yJlgDa6xbqUskGdNhBLnhm4gHsuePUmZsGK
	 QALR32228H3ow==
Message-ID: <1697ba57-cc08-4a1b-b2cf-017cf3ca9639@kernel.org>
Date: Tue, 15 Dec 2026 10:56:36 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v17 0/2] crypto: qce - Split the crypto driver into core
 and crypto parts
To: Bartosz Golaszewski <brgl@kernel.org>,
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Thara Gopinath <thara.gopinath@gmail.com>,
 Herbert Xu <herbert@gondor.apana.org.au>,
 "David S. Miller" <davem@davemloft.net>,
 Stanimir Varbanov <svarbanov@mm-sol.com>,
 Eneas U de Queiroz <cotequeiroz@gmail.com>,
 Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
 Eric Biggers <ebiggers@kernel.org>,
 Demi Marie Obenour <demiobenour@gmail.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Russell King
 <linux@armlinux.org.uk>, Abel Vesa <abelvesa@kernel.org>,
 Udit Tiwari <udit.tiwari@oss.qualcomm.com>, linux-crypto@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, stable@vger.kernel.org,
 Pankaj Patil <pankaj.patil@oss.qualcomm.com>,
 Jesse Casco <jesse.casco@gmail.com>
References: <20261209-qce-fix-self-tests-v17-0-7845dd46b078@oss.qualcomm.com>
 <hh4z7dvzfcq6hxqohkooikgwqdq7ows6is3jzxqrottrm5lb6a@hfjuq22ubd5e>
Content-Language: en-US
From: Konrad Dybcio <konradybcio@kernel.org>
In-Reply-To: <hh4z7dvzfcq6hxqohkooikgwqdq7ows6is3jzxqrottrm5lb6a@hfjuq22ubd5e>
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/14/26 9:37 AM, Bartosz Golaszewski wrote:
> On Wed, Dec 09, 2026 at 10:48:42AM +0100, Bartosz Golaszewski wrote:
>> Most users don't want to enable the crypto features of the Qualcomm
>> Crypto Engine driver. However, they still want it to scale down the
>> interconnect votes to 0 when unused. Additionally, more features for
>> this IP will be supported in the future (for instance: for secure media
>> playback use-cases) but this functionality will most likely require a
>> new in-kernel API.
>>
>> The best course of action in this case is to split the driver into its
>> core part and sub-modules providing additional functionalities
>> registered with different kernel subsystems.
>>
>> This series contains a single fix followed-up by a commit spanning
>> crypto and soc drivers doing the actual split.
>>
>> Merging strategy: with Acks from the SoC drivers and ARM-SoC, this
>> should go for v7.5 through the crypto tree.
>>
>> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
>> ---
> 
> Bjorn, Konrad, Abel: this has cleared sashiko now. Can I get an Ack for
> the SoC part for Herbert to take it through the crypto tree?

Acked-by: Konrad Dybcio <konradybcio@kernel.org>

Konrad

