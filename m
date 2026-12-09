Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C313606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 16:13:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sJP69lyB;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=WYcy8eNq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/AWcvrqFq7iRCQEETklw4t7jci/xPqo8oLbrvV1TLyw=; b=sJP69lyBd/mcnT
	6zrxzUIx+wD8V9Y6XlEF3aieYzYQbTvGzAtGHarK22/jTX23a2eEbVFGi+Sinuj2zjEWPwdyW6AbU
	uwun15u6HoikzSe0BlqGr1pnOyIUXGbx7H90UwfC7yGeGs9m6SuBXcVnv6HjQQrFjMw1LtMJ4jvyT
	PCJzZ9VDkc4upFI2inu3XkUo256r4t+ztVxc2nZtbp8isSiO7Ounkud1fyUZgCGOdwJXTO6AN0Kqm
	/1bit1xysLM5/QmU2lGGC/U0TfsuGEEzmVv7eSf29UF+YTzN1j2qzKDkxBeBAhHGCQwnXbLKIRog1
	jU0BCNgWYXRu/O7KDwUA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKIT-0000000Cb6q-0Vm2;
	Wed, 09 Dec 2026 16:13:37 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKIQ-0000000Cb6P-1eWs
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 16:13:36 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 6A88A143D;
	Wed,  9 Dec 2026 08:13:29 -0800 (PST)
Received: from [10.57.33.5] (unknown [10.57.33.5])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 111A83F7B4;
	Wed,  9 Dec 2026 08:13:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796832812; bh=Xnzf96zI0Gv5QsCbt/lW5Aoh11doYhkkyEqOnGPEZkQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=WYcy8eNq46YKbJqHVj1RAWZ1RzWSpd6RliPcw5SJv5Yedz+ujat/DXwQyo2iApvjZ
	 y3pn65PZhCeb6+xtpQljUKmcDNrYPausHzN0wIggw6BXtvE/85WmThhVO65c3AStOe
	 RGtA4+K6mr4AobrzF9j2dalIVnq61qZ/awrQkTEg=
Message-ID: <cecd1058-4e7c-4d73-a21a-67822460eb6e@arm.com>
Date: Wed, 9 Dec 2026 16:13:20 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 00/11] KVM: arm64: CCA: Prepare Realm memory management
To: Abhishek Kumar Gupta <abhishek.gupta@oss.qualcomm.com>,
 kvm@vger.kernel.org, kvmarm@lists.linux.dev
Cc: Catalin Marinas <catalin.marinas@arm.com>, Marc Zyngier <maz@kernel.org>,
 Will Deacon <will@kernel.org>, James Morse <james.morse@arm.com>,
 Oliver Upton <oliver.upton@linux.dev>,
 Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu
 <yuzenghui@huawei.com>, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, Joey Gouly <joey.gouly@arm.com>,
 Alexandru Elisei <alexandru.elisei@arm.com>,
 Christoffer Dall <christoffer.dall@arm.com>, Fuad Tabba <tabba@google.com>,
 linux-coco@lists.linux.dev,
 Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>,
 Gavin Shan <gshan@redhat.com>, Shanker Donthineni <sdonthineni@nvidia.com>,
 Alper Gun <alpergun@google.com>, "Aneesh Kumar K . V"
 <aneesh.kumar@kernel.org>, Emi Kisanuki <fj0570is@fujitsu.com>,
 Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com,
 Lorenzo Pieralisi <lpieralisi@kernel.org>,
 Kohei Enju <enju.kohei@fujitsu.com>, lokanadha.r@oss.qualcomm.com
References: <20261204115725.45272-1-steven.price@arm.com>
 <5b839140-8a56-409d-a418-1cc03656d2a6@oss.qualcomm.com>
From: Steven Price <steven.price@arm.com>
Content-Language: en-GB
In-Reply-To: <5b839140-8a56-409d-a418-1cc03656d2a6@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_081334_932177_78DDF5D6 
X-CRM114-Status: GOOD (  13.65  )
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 08/12/2026 10:58, Abhishek Kumar Gupta wrote:
> Hi Steven,
> 
> On 04-12-2026 17:27, Steven Price wrote:
>> This series adds the memory management plumbing for CCA, building on the
>> basic RMM support [1]. Thanks to everyone who reviewed and tested the
>> earlier versions.
>>
>> The patches introduce internal Realm VM state, prepare Realm stage-2
>> setup and teardown, and provide RTT mapping and invalidation helpers.
>> Realm memslots are restricted to the lower half of the IPA space because
>> the protected and shared halves alias each other. The final patch
>> connects the helpers to KVM's stage-2 MMU operations.
>>
>> This is the memory management portion of the larger Realm host series.
>> Realm descriptor creation, REC entry and exit, activation, and the new
>> uAPI follow in the integration stack. This series alone does not enable
>> Realm creation.
>>
>> The integration branch [2] includes Realm creation, REC entry and exit,
>> and the remaining host support on top of this series. The MM branch [3]
>> contains just this series.
> 
> [snip]
> 
> We tested the v6 integration branch [1] on our internal virtual platform
> and successfully booted Realm VMs using both kvmtool [2] and QEMU [3].
> 
> We also ran the kvm-unit-tests [4] against the integration branch. All
> applicable tests passed, except Realm PMUv3, which remains unsupported
> due to a known RMM limitation. This is expected.
> 
> 
> [1] https://gitlab.arm.com/linux-arm/linux-cca
>     branch: cca-host-mm/v6/integration
> [2] https://gitlab.arm.com/linux-arm/kvmtool-cca.git
>     tag:cca-kvm-v20
> [3] https://lore.kernel.org/all/20261109223110.1619504-1-
> mathieu.poirier@linaro.org/
> [4] https://gitlab.arm.com/linux-arm/kvm-unit-tests-cca.git
>     branch: cca/v4
> 
> For this series, feel free to add:
> Tested-by: Abhishek Kumar Gupta <abhishek.gupta@oss.qualcomm.com>

Thank you very much for the testing!

Steve

