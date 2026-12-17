Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E58EC606A336
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 10:50:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zRSReFau;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ZD3cjA+z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=tPgVAVG4tUVOL1R4ihKDDdr4aDvyObTA6Pax0yNc16Y=; b=zRSReFauImUSXf
	FKFHaqhjqOwhnYAL2ps0tLb+2U5zLuK7/UbEQQzpAh+bdDKaz9g4uPprakVIUXA57L+kVcGL3yxtn
	QvzFDp7Szl8UW9+1TapKDr6GrLgpuiFT8r/DS35DHBYzkrwsIELVolos9Tg7qY2sNTVt1A/OYR4i2
	/YF4ZPasRKZNIKz217P+CiqMAJUgl+XGAS+ukZX7chpx9STGtAiJunkReYcX7VFmdiSvdwRELKCGL
	AS2JG9dEuGje434GzKFQJ+GG4hzQw5Nl5ooJojEUJjgQ173EZVO+8x/aurtib5F6LiKZDei8dU0qO
	LWXcTbCKoI3BgFmTkPNA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe948-0000000GT6W-331u;
	Thu, 17 Dec 2026 10:50:28 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe940-0000000GT5L-3ze3
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 10:50:27 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 670DE1476;
	Thu, 17 Dec 2026 02:50:17 -0800 (PST)
Received: from [10.0.128.178] (e122027.cambridge.arm.com [10.0.128.178])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 8796E3F628;
	Thu, 17 Dec 2026 02:50:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797504620; bh=VmcwisQULRxHj0BEd9eO9EBh9fVfuHTEBAefw5Jf8G4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=ZD3cjA+zUU4y54kANldM8AVnnRcVLDsQzny6nL2G7mBM1io1Maoma7Vds41VEPy4v
	 pGcng6Ijqw6frs3pH2SIYFIfP7gsvlYRlMFV3dw0oQETetOoYrZ3RC9/X0mO4HPCmn
	 QLzgSfZoqb4YYv8mYwJn+YpC6YBIPWEAUuisAZdY=
Message-ID: <9d06e764-d0ba-44d6-b6c9-c492dbf2a467@arm.com>
Date: Thu, 17 Dec 2026 10:50:12 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 00/12] KVM: arm64: CCA: Prepare Realm memory management
To: Kohei Enju <enju.kohei@fujitsu.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev,
 Catalin Marinas <catalin.marinas@arm.com>, Marc Zyngier <maz@kernel.org>,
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
 Lorenzo Pieralisi <lpieralisi@kernel.org>
References: <20261216161749.161009-1-steven.price@arm.com>
 <ayNvXadIuzzLMNSP@FCCLS0092175.localdomain>
From: Steven Price <steven.price@arm.com>
Content-Language: en-GB
In-Reply-To: <ayNvXadIuzzLMNSP@FCCLS0092175.localdomain>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_025022_575323_92A9A936 
X-CRM114-Status: GOOD (  14.53  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 17/12/2026 05:17, Kohei Enju wrote:
> On 12/16 16:17, Steven Price wrote:
>> This series adds the memory management plumbing for CCA, building on the
>> basic RMM support [1]. Thanks to everyone who reviewed and tested the
>> earlier versions. Because of the changes to the teardown paths I
>> haven't kept the Tested-by tags and I'd appreciate it if you could double
>> check everything still works.
>>
>> The first patch is new and rejects unexpected stage-2 access-flag faults
>> for both pKVM and CCA Realms. The remaining patches introduce internal
>> Realm VM state, prepare Realm stage-2 setup and teardown, and provide
>> RTT mapping and invalidation helpers.  Realm memslots are restricted to
>> the lower half of the IPA space because the protected and shared halves
>> alias each other. The final patch connects the helpers to KVM's stage-2
>> MMU operations.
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
> Hi Steve, thanks for updating the series.
> 
> I tested the v8 integration branch, booted Realm VMs, and ran some
> workloads inside them on our real hardware. I haven't encountered any
> issues so far.
> 
> For the series:
> Tested-by: Kohei Enju <enju.kohei@fujitsu.com>

Thanks once again for testing!

Steve


