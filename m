Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48762606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 09:24:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=howlLyTm;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=exY715ZA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4o1CDyUlCxk+KUGgdpzT6IiS6Bl9HQBIGKPGqfyrTDA=; b=howlLyTmqmGQ3a
	8xTF9kZ4tBxgR1JJG11X1ZUSkS2YaZHiv0YzvnoJKoOz0o/kF1DvI4epA6hCKMCg24zxVFNl2999S
	5ihSmn7kQCJg5bywzILUfbnllaNeCl8S8XEVUriOzsq/8J2teXAq5Jm6IcVhuXFdbKkr0EWSFR6QL
	e6BrU1CFEMc5jtC1EA5BvZoMiBOmHQUB8UsJ8RYEZNIPZrf7yL1ZJOsV5UXliQ8Q84/BIvv3qEJyQ
	UNTN1fs9bZBv6PuJBb6c38vY8slzUnK/Ly4C4LpE/86BNkQxRUS0oWEMmqtJY5Q6tTr3hWE+uAbyR
	NLRL1b6SqniDLL+F9KOg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd2IP-00000006thR-0l3k;
	Mon, 14 Dec 2026 09:24:37 +0000
Received: from out-211.mta0.migadu.com ([2001:41d0:1004:224b::d3] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd2IL-00000006tgJ-2ecL
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 09:24:35 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=hrJaKNycDq+r4EWqayTIQH6h/P/sefGjDgQRSTQER3M=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797240269; v=1; x=1797845069;
 b=exY715ZAIKL1IctkUtbVaBiEs6fpbeLFFft4TzWNH0DWQ4X3EUxntRvozMqiqJy+5UtE7Ncy
 bj+ooKuvefv64NszW+O3VrZBpwJzO65lhmho633zVQqI2Av/RbX3SNX0Hb5BEF0yQxiP00pyAbB
 2P/j9CAUB0wKfhgpTEsNNoIs=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 37f6cb75efcae02b;
	Mon, 14 Dec 2026 09:24:29 +0000
X-Mizu-Trace-ID: 37f6cb75efcae02b
X-Migadu-Flow: FLOW_OUT
Message-ID: <4ea46c9f-8b54-4d53-925a-ca541548366d@linux.dev>
Date: Mon, 14 Dec 2026 01:24:24 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 00/20] Add Counter delegation ISA extension support
To: Paul Walmsley <pjw@kernel.org>
Cc: patchwork-bot+linux-riscv@kernel.org, linux-riscv@lists.infradead.org,
 will@kernel.org, acme@kernel.org, anup@brainfault.org, irogers@google.com,
 robh@kernel.org, mark.rutland@arm.com, jolsa@kernel.org, krzk+dt@kernel.org,
 james.clark@linaro.org, namhyung@kernel.org,
 linux-arm-kernel@lists.infradead.org, conor@kernel.org,
 linux-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org,
 devicetree@vger.kernel.org
References: <20260807-counter_delegation-v9-0-58658104e487@meta.com>
 <179680500590.1711737.8437743032289997375.git-patchwork-notify@kernel.org>
 <1a89bc07-b216-4a0b-90cb-2d3275d8a451@linux.dev>
 <b1c518a0-837b-27fd-78e4-875360d4a9ff@kernel.org>
Content-Language: en-US
From: Atish Patra <atish.patra@linux.dev>
In-Reply-To: <b1c518a0-837b-27fd-78e4-875360d4a9ff@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_012434_030370_AEC096E8 
X-CRM114-Status: GOOD (  12.51  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/11/26 7:40 PM, Paul Walmsley wrote:
> Hi Atish,
>
> On Fri, 11 Dec 2026, Atish Patra wrote:
>
>> Hi Paul,
>> I have sent a v10 based on riscv/for-next that you can apply directly after
>> dropping the existing patches.
>> If it is too much hassle, please let me know. I can send the fix commits for
>> appropriate original commits that
>> you can squash as well. Please let me know whatever you prefer.
>>
>> Thanks for rebase and queuing the patches!
> Thank you for updating the series so quickly.  I went ahead and replaced
> the rebased v9 with your v10 in riscv/for-next.
>
Thanks. Sashiko found couple of minor regression against mainline this time
due to previous rebase errors. I will send a separate fix for that. If 
you can squash
it, that would be great.

The other sashiko review comment/proposed fixes are new corner case bugs 
that I will
send a separate series that can be merged later.


> - Paul

