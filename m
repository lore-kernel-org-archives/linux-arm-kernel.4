Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F7FB606A692
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 10:10:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pgEGxC86;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cU+FlyBc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jnzloVRpHE6MZFivNso1HhtsO+8qqh8IPvCoPTFH3xM=; b=pgEGxC864IDLcs
	IbMOgurEBm4C8rjG14ea239MW0EU6CpJHjfVYO70vL9cZQD1jVUiAp8+h0xElTH85Wj4Oy4C53QSC
	6P3mD25ujGuvFWu4snVEORryerWoxJ7aOM1QXwD+3fmqj3Q9jMTdei98ZhadIXivrBT1JdefBgf91
	ykZ83BBlU0zT7eLhXbyZZXoZlYw7luvX3D7k2xntj865khuHE69ePfrZqBDQ3dsvkZfXGuzGbGhHH
	ksEtNslxbMt2Ogx5qAAYhnXzP05MinVL2FU+v9x5KORh8tMbYkZloBPMNxVu5iEJEPUUCqrk9Uj1g
	TtDQswbIPbQ0SYSJz9qQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbb6p-0000000EWFF-3GXR;
	Thu, 10 Dec 2026 10:10:43 +0000
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbb6n-0000000EWEU-0IOK
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 10:10:42 +0000
Received: by mail-wm1-x332.google.com with SMTP id 5b1f17b1804b1-4bc1ec9e134so1957645e9.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 02:10:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796897438; x=1797502238; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jnzloVRpHE6MZFivNso1HhtsO+8qqh8IPvCoPTFH3xM=;
        b=cU+FlyBchWdIXNF0niKF8ZLUrLnNYg/kBLKzqlpzCakhGkmapZQs5q6bC+MVgdGHSO
         lPM3hwSGVqpAz1Qg5D+kFsK8/mehUpGYwHZMfmMK/Axrx81yAAim1qxH+3Z4OTzev1Et
         n2ZPOpsvRPpOXALDjvaJvRNpo6+hh0Bl42GmJM1om8KT7IIVTSTtqC4ngDprco3uhwrU
         x7FxF8MvjJJAJ7+W+OQKEZqBiPCyWNanckdNPgbi9vrDMGqRJNJthCRWyHybUCw3WUye
         CqpHtOyw6z6WLgrSraJ6qVByvbnxU++sm/BJNrjkmfsk2m5DyJHGDAec0NGTBAf5MIxI
         MOtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796897438; x=1797502238;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jnzloVRpHE6MZFivNso1HhtsO+8qqh8IPvCoPTFH3xM=;
        b=qSA9Wfp65OZ3tzvgM5XE52S042Ued+zBsnOloI+UkqdeSrXg3BO+3IIXX7av1ABI6g
         k3sloth2AfEGSGoyC2Bc01q9VWfyG3KGy6Yh9RtQHnveGAxKRCtHOt5oWfkNEQjxhpbX
         MlruIyukxyy81vHwXMVzoEEW/36xQGvzfxHkAQZKmXUGzE2XaDjCsQINZpilpcBwLDbn
         B1Qr4zAA/0WQhtAj/H9Yi1CyrrCIsCYvJYsV05PPoV/n01KcDPI5NU//fFwvgH4eR7Ed
         ebly1C8bzFESo0W+8VztBPdkzZ1ESdQuczEFuJQlWMkSIo5vjJ3XpHgBERSJbgA9WjI/
         dJ7Q==
X-Forwarded-Encrypted: i=1; AL+hErHkRXO6F40p38NM89L9SYY2ueHatqM52ardtYHGKeFBnj8bpNphR/tBK7iMReSVUtIB9LKQ+dyy9/chAgEqvtph@lists.infradead.org
X-Gm-Message-State: APuU4Z/I4QSp3apNddRwnklnhqWMsfrS5gCOCZvzsuCEyiNpHZjiSo8Y
	BHLxja5F+hdY0IH0fiiWwRBGGC6JtKqzZnVPARp1zahzSPhqwXQAWe+xvsGJOZgzxGw=
X-Gm-Gg: AZFdTZfXnCu85Fwv2srHJLDVGAbIiMPVFm1uWpuBXSacNpT2ToMNe20Q3qYBRYL/LM9
	KEspS1gFgDzL1Hv5Pj9sf3RFTWvyqu5+ZrpCpKcRr8ImOhNeApwBT5tsWUEJyoO5baIiF5yX+xr
	a0OcG/70S8FCLvickOAhPKC9OjjMuCWFjI5SqkYvTKaox4sYkhd3iexaADkuqjN0g1vanrp8rny
	611c/8urN+qxR+jdozLDA6Q+5jz91u+nVGMfPQb29Wudp0N2UdOkM3zRbym7tPM7S34mogr9w0I
	ZV5jmxBhAkoPHLqcT81nWexXIbtlI+SPa2/19kNdf7hKi1NL4cyR6vpVE6Tx0D2aqixhlRMmNV4
	IyhCWKsOiAwrbVa9ljlbi46gC/ypBa5y3Vl6zjyCpQg/bM7X16nYvVNSo7JGoG1IkKf54Hkb5LV
	b9iW2a76Xqfd+6obseg/M0S1aYRHKxidWra9ls8cQ80MvBJXDbX0ODpWMg0zneab/HcRhGp+Z7G
	V4uXXgPn8/JTXjE3GpF7fbBoiJuEhpDiiOqh5rFjvCJV0OSzf/CKNpcOHFJd3hGKvSjJRkIW0u2
	YfkwrrvjbMb7ZTYTIr9JezUAHTWcb1VJbQ==
X-Received: by 2002:a05:600c:8b09:b0:4a1:fbd2:f689 with SMTP id 5b1f17b1804b1-4bc151a32d1mr52029925e9.7.1796897438360;
        Thu, 10 Dec 2026 02:10:38 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9bccsm41013485e9.4.2026.12.10.02.10.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 02:10:37 -0800 (PST)
Message-ID: <ed8a2ade-dfb7-4b45-8d0a-129b3815b63d@linaro.org>
Date: Thu, 10 Dec 2026 10:10:36 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] perf arm-spe: Honor --time ranges when synthesizing
 samples
To: Jan Bernloehr <jbernloehr@nvidia.com>
Cc: Leo Yan <leo.yan@linux.dev>, Will Deacon <will@kernel.org>,
 Mike Leach <mike.leach@arm.com>, John Garry <john.garry@linux.dev>,
 Namhyung Kim <namhyung@kernel.org>,
 Arnaldo Carvalho de Melo <acme@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 Matt Ochs <mochs@nvidia.com>, linux-perf-users@vger.kernel.org
References: <640ec2fc-12a8-4ea2-9332-4c8285204db1@linaro.org>
 <20261207154706.15694-1-jbernloehr@nvidia.com>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <20261207154706.15694-1-jbernloehr@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_021041_153321_242F79BF 
X-CRM114-Status: GOOD (  23.22  )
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
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 07/12/2026 15:47, Jan Bernloehr wrote:
> On 01/12/2026 11:56, James Clark wrote:
>> A zero timestamp could be V2 erratum 2813408, but "days old" would be
>> something new wouldn't it? It says that timestamps could only be "zero
>> or off by one tick in some cases".
>>
>> I think we should dig into what the root cause is before coming up with
>> anything. Can you share a perf.data file that has the issue? Maybe one
>> file with the 0 timestamp and one with the days old timestamp.
> 
> Hi James,
> 
> Agreed. The big files from before weren't kept, so I recorded short
> sessions on GB200 (Neoverse V2, 36 CPUs per job), each:
> 
>    perf record -e arm_spe_0/branch_filter=1,event_filter=0x2,jitter=1,period=1048576/u \
>      -m ,4M --sample-cpu -- <1 s busy loop pinned to each CPU>
> 
> About one in five per-CPU traces starts with a record whose timestamp
> is left over from the last SPE use of that CPU:
> 
> - Back to back sessions, about 1 s apart: 34 of 180 per-CPU traces.
>    The stale timestamp is either exactly the last timestamp of the
>    previous session on that CPU (10 cases) or 0.1-1 ms after it (24).
> 
> - First session on a node: 3 of 36 traces on one node carry an
>    8.4 day old timestamp, 6 of 36 on another a 10 hour old one. Both
>    times fall inside an earlier SPE profiling job on the same node; on
>    the second node, at the end of that job's 20 s recording window.
> 
> - Zero: in an earlier run on a node up 2.4 days, 6 of 36 traces start
>    with TS 0. I found no SPE profiling on that node since boot in our
>    job records, but I can't rule out other use. So 0 may just be the
>    value after reset.
> 
> The records themselves are new: the PID in the context packet belongs
> to a process that only exists in the new session, and the PC and raw
> bytes match nothing from the previous session. Sometimes two or three
> consecutive records carry the same stale value, even across a context
> switch; after that the timestamps are fine.

Hi Jan,

Thanks for the details, I'm checking internally in Arm if there is some 
workaround we can do in the driver to clear the old timestamps. It also 
sounds like we should ignore the first N number of samples (or their 
timestamps) in Perf on V2, but I also need to find out what the highest 
value N can be.


