Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37715606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 07:21:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JLwjeb7D;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=VOTZUI7i
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2dlE9FFKXt0w1jFd4NXNVHWprpLb08tLDhRaZofVBEg=; b=JLwjeb7Daxc6D1
	JfZ5wlMVl/4UtMgJx8Do4HpiA5S6m1StjEREW60h5MOGIOMT+5KYEZ9VFHAVj0Elj62T9W3OLbZts
	awvy/MeuV3YfjbtDQ626W8VRJjYnbBUM5YXuhrjOm35RncTjiBa5FyMgvDNhSBc//epsJI6HK3lZE
	p6zRw24tadYz1Rm5NnO5YrIxt/QahK71Jet+ZgQsvueuiukYUqmBvdta6eRJBuHNLTxBpwFzSSI4A
	9HlLuw7kK2pKpcE/olB0Su6Etwh2TJydIOGbmbh3s0xhC0SypIphxRwJiJw9zGfUVFe0WS7Y/dIbL
	WSWBJmFzjbh90rIV2tYQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdMr7-00000009mdd-07ya;
	Tue, 15 Dec 2026 07:21:49 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdMr4-00000009mdG-07LH
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 07:21:47 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 871841477;
	Mon, 14 Dec 2026 23:21:41 -0800 (PST)
Received: from [10.164.19.72] (unknown [10.164.19.72])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 414DD3F632;
	Mon, 14 Dec 2026 23:21:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797319304; bh=RLqIW/9u12z+Zt86TGclg2dekurDEOQ+eALnQNyxHas=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=VOTZUI7ia4oVpnEOaGKEQYerWcjEJfallkC/Lc2QNczCr/G4MmY0zhnmPvQOs5ZwG
	 Oq1EIfOnu/vA1+UoDldk3k+D7uAQ9dLwtzt5H6Mm8/ZA97s1ECq9aLQN05yVviAJst
	 0oLIUgKf7RO/Az1pwhnP7t3OpTG+RxXH1LOVjSMk=
Message-ID: <83114410-3f27-4752-8474-b805a5bb659f@arm.com>
Date: Tue, 15 Dec 2026 12:51:36 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 02/14] mm/userfaultfd: flush pending reclaim batch
 before filling private shmem PTEs
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Ryan Roberts <ryan.roberts@arm.com>,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Nick Piggin <npiggin@gmail.com>,
 Peter Zijlstra <peterz@infradead.org>, "Liam R. Howlett"
 <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Lorenzo Stoakes <ljs@kernel.org>, Linu Cherian <linu.cherian@arm.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mm@kvack.org, stable@vger.kernel.org
References: <20261214164156.176202-1-ryan.roberts@arm.com>
 <20261214164156.176202-3-ryan.roberts@arm.com>
 <ec77db77-4f99-4565-9008-4ea7e1ad8a38@kernel.org>
Content-Language: en-US
From: Dev Jain <dev.jain@arm.com>
In-Reply-To: <ec77db77-4f99-4565-9008-4ea7e1ad8a38@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_232146_158725_94945E45 
X-CRM114-Status: GOOD (  15.15  )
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
X-Spam-Status: No, score=-9.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 14/12/26 10:20 pm, David Hildenbrand (Arm) wrote:
> On 12/14/26 17:41, Ryan Roberts wrote:
>> Reclaim can clear a read-only PTE mapping that maps a shmem folio and
>> release the PTL while the TLB flush is still pending. For a MAP_PRIVATE
>> mapping, UFFDIO_COPY can fill that empty PTE with an anonymous page
>> containing data supplied by userspace. UFFDIO_ZEROPAGE can install the
>> zero page. Neither operation needs the old shmem folio's lock, so either
>> can complete before reclaim flushes the old translation.
>>
>> On x86 and arm64, a thread can therefore read the old shmem data even
>> after the ioctl has returned and another thread sees the new contents.
>> On arm64, installing the replacement PTE before the old translation has
>> been invalidated can also violate break-before-make requirements.
>>
>> CPU 0 (reclaim)          CPU 1 (UFFD handler)     CPU 2 (reader)
>> =======================  =======================  ======================
>>                                                   Cache VA -> A (RO).
>> Clear the PTE for A.
>> Batch the TLB flush.
>> Drop the PTL.
>>                          UFFDIO_COPY takes PTL.
>>                          Find the PTE empty.
>>                          Install VA -> B.
>>                          Drop PTL and return.
>>                                                   Load VA through the
>>                                                   cached mapping to A.
> 
> I think I argued somewhere already why we don't really care about it, and why i
> skipped this (and more similar things, like during UFFDIO_MOVE). In short:
> that's not how UFFD is used. UFFD users either zap or never fault in in the

Assuming we don't expect UFFD users to be actively faulting in, this race
describes a case in which the UFFD VMA was mapping pages, and the kernel
took them out transparently. Surely then this is a kernel bug?


> first place.
> 
> Otherwise your UFFDIO_COPY / MOVE / ZEROPAGE will just fail unpredictably.
> 
> So I don't think we have to worry about this in the context of this series.
> 


