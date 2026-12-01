Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1D48606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 17:00:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RRk9zoEp;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=GHG4nEdF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=WoqzJK4pMNYKNomqcnf+HDFffCB3ggcTsMqARCjaAVs=; b=RRk9zoEpiy3lJt
	aHvItgVFQC9nY5UZ7wCOK16FnYPLDdFbi8To1rhfNXBa24Zf3t0QkqYrFPw9U3MCf/eoyEG1E6pRD
	lBkc3x4Kza7Jcw6FCRzBr/kn6yuUE64n2xRRxFJnNmAbh3rxBv0EHvUyK9YPYweApw8K5/jiSH6KM
	VOtHhPApKFxDP7PdPVg9E+4gwtl6RxpeBE1gftQxG0P81E3StY41Yva6dlozkOyRrfUesUVdWNw7Q
	muiBK5VfH3cQFeDxypd22KiYMHj4W8dkbVPz1vF2gDyGeK21/I1xHyviizh66ngr5AUicvAEHja/4
	1MjUfhXBksYacnLD+kXg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYRDi-00000008pnc-3OWi;
	Tue, 01 Dec 2026 17:00:46 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYRDg-00000008pn0-1HzX
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 17:00:45 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 278751575;
	Tue,  1 Dec 2026 09:00:40 -0800 (PST)
Received: from [192.168.178.24] (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id D1E403F86F;
	Tue,  1 Dec 2026 09:00:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796144442; bh=udEoO0vz/RvsNWWe6AIjHYGeUYV4wWzgUpbCjIANSEQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=GHG4nEdF15uBnWHS+MjpC8InNLj92SszG0EpOiK+j6SYo/OlgKMHCSIDGXaOKp94T
	 KjcoY/RMtaX2SWshJzlR6V92zMJ/4Qn5dotcZYO6uNSWwyb2YDHbI4mvsvhba46BJc
	 ccHv/PnhF/UdKfCSs/PE2AfiyUdX2/t4Wh9qX3C4=
Message-ID: <38206aa3-128a-4a96-b44c-88de8efaff93@arm.com>
Date: Tue, 1 Dec 2026 18:00:22 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 5/5] arm64: dts: allwinner: add Radxa Cubie A7A board
To: Enzo Adriano <enzo.adriano.code@gmail.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, wens@kernel.org,
 jernej.skrabec@gmail.com, samuel@sholland.org,
 Maxime Ripard <mripard@kernel.org>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
 linux-kernel@vger.kernel.org, Junhui Liu <junhui.liu@pigmoral.tech>,
 Pablo Mazzini <pmazzini@gmail.com>,
 Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
 Alexander Sverdlin <alex@sverdlin.org>, Jun Yan <jerrysteve1101@gmail.com>,
 Lukas Schmid <lukas.schmid@netcube.li>,
 Cristian Filipescu <filipescu.cristian@gmail.com>,
 Norman Herms <dockseed@proton.me>
References: <20261126-a733-cubie-a7s-dt-v6-0@gmail.com>
 <20261126-a733-cubie-a7s-dt-v6-5@gmail.com>
 <1jik1ild9n.fsf@starbuckisacylon.baylibre.com>
 <4c9ea902-24fd-4065-82b7-41d6df43b082@arm.com>
 <20261127-a733-dt-v6-04-reply@gmail.com>
Content-Language: en-GB
From: Andre Przywara <andre.przywara@arm.com>
In-Reply-To: <20261127-a733-dt-v6-04-reply@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_090044_391474_572B6BAF 
X-CRM114-Status: UNSURE (   9.57  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Enzo,

On 11/27/26 19:07, Enzo Adriano wrote:
>> Ah, indeed, good catch.
> 
> Thanks. v7 uses <&reg_bldo1> for vcc-pk-supply, with a note in the
> patch.
> 
> On a different point: shall v7 rename osc32k-clk to clock-osc32k, as on
> the A7S and A7Z? The schema still accepts the old name (deprecated), and
> CHECK_DTBS is clean.
> 
> Also, is no-1-8-v on &mmc0 fine with you? It ties to Jernej's question
> on 2/5 [1] and your reply [2].

While you are at it, can you also adjust the LPDDR5 VDD2L voltage range, 
to match what we discussed on the A7S board?
So ELDO1 should range from 0.87V to 1.12V, to accommodate the possible 
LPDDR5 VDD2L range.

Many thanks!
Andre

> 
> [1] https://lore.kernel.org/r/p3YaXlLJTguQBGnWyMpb1w@gmail.com
> [2]
> https://lore.kernel.org/r/9ab5f851-1b56-49ed-bfdd-46abdbdda1c0@arm.com
> 
> Enzo


