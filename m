Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3886B606A691
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 03:22:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qpWoBi1S
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=CrMhIhxhc3/0696TuC4HnmbW6Ihc8vDLqzis2gLIWGM=; b=qpWoBi1SFEIa6f
	6XAPXPRqt19G42T9TwB6SgbDCsHcB7kE8qaG3YpDNtYlHDq+zOtYqL1eWPOpGjqalZ1RBV7dq2+1d
	rhSTNcFAqBpCaQAvOcWtrzvZ1v2AEteTUWP5DSt/Az+y8PtlfZYz901x8yRHG5/qWx8toUg0tDocu
	OD3CLbG4OL6psM9Jmtor9fcccp+NijWYV3Ed3l5GAuCbD0sE96bfK4ccWKGU8Mr//OHlxu8tIxoWM
	PUruSS/G4lrdMnrr2DZUh4PO0P1j8F7Tq4EdVXIcxIEh+XolzRtr5jvOA5/dm9dr1XhlOOAayNFfP
	jcG9FTCP6ZKvUZRUUq8w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbrD7-0000000HAwx-0Lzm;
	Fri, 11 Dec 2026 03:22:17 +0000
Received: from dggmsgout11.his.huawei.com ([124.71.93.99])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbrD2-0000000HAw2-34ht
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 03:22:15 +0000
Received: from mail.maildlp.com (unknown [172.19.163.177])
	by dggmsgout11.his.huawei.com (SkyGuard) with ESMTP id 4jlvxV1fRGz1c1Ct
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 11:21:34 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.252])
	by mail.maildlp.com (Postfix) with ESMTP id 8067B40B15
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 11:22:07 +0800 (CST)
Received: from [10.67.111.192] (unknown [10.67.111.192])
	by APP3 (Coremail) with UTF8SMTPA id _Ch0CgD38VBebBtrFR1yAg--.8040S2;
	Fri, 11 Dec 2026 11:22:07 +0800 (CST)
Message-ID: <633ad590-0974-4c14-8f86-09557eb5970e@huaweicloud.com>
Date: Fri, 11 Dec 2026 11:22:06 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH bpf-next v2 1/3] arm64: cacheflush: Avoid migration
 between ISB and sending IPIs
Content-Language: en-US
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Cc: Daniel Borkmann <daniel@iogearbox.net>,
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>,
 John Fastabend <john.fastabend@gmail.com>,
 Puranjay Mohan <puranjay@kernel.org>,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>,
 Marek Szyprowski <m.szyprowski@samsung.com>, Barry Song <baohua@kernel.org>
References: <cover.1796919881.git.xukuohai@huaweicloud.com>
 <1cf5a326c24d15fcebd1821878f1cc6b90647df4.1796919881.git.xukuohai@huaweicloud.com>
 <DNHCF6T3UC1E.EYEELB7HPFZZ@gmail.com>
From: Xu Kuohai <xukuohai@huaweicloud.com>
In-Reply-To: <DNHCF6T3UC1E.EYEELB7HPFZZ@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CM-TRANSID: _Ch0CgD38VBebBtrFR1yAg--.8040S2
X-Coremail-Antispam: 1UD129KBjvJXoW7ZF43Kr1fXF17KF18Gw43trb_yoW8XFWDpr
	WSqr4j9ws7Ww4Ikws7Wa1UZFyrZr47tFyrtryrWr13A345G3W2grWfK3W0vFWrur4ruF1a
	yr4jq34rtFn8ZFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvjb4IE77IF4wAFF20E14v26ryj6rWUM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4
	vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xIIjxv20xvEc7Cj
	xVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWxJr0_GcWl84ACjcxK6I8E87Iv6xkF7I
	0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40E
	x7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x
	0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkIwI1lc7CjxVAaw2AF
	wI0_GFv_Wryl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4
	xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r4a6rW5
	MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I
	0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWU
	JVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUIa
	0PDUUUU
X-CM-SenderInfo: 50xn30hkdlqx5xdzvxpfor3voofrz/
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_192213_101463_1E43F6B8 
X-CRM114-Status: GOOD (  13.66  )
X-Spam-Score: -2.6 (--)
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
X-Spam-Status: No, score=-6.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/2026 4:42 AM, Alexei Starovoitov wrote:
> On Thu, Dec 10, 2026 at 08:29 AM Xu Kuohai <xukuohai@huaweicloud.com> wrote:
>> flush_icache_range() ends its cache maintenance with a local ISB in
>> caches_clean_inval_pou(), then calls kick_all_cpus_sync() so every
>> other CPU refetches the text. The task can migrate between the ISB
>> and the IPI broadcast. In this case, the CPU that broadcasts the
>> IPIs misses both: the ISB ran on the old CPU, and the IPI skips the
>> sender. It can execute stale instructions it fetched before.
> 
> Not quite. There is no scheduling point between isb and get_cpu().
> An irq can preempt the task there, but its eret syncs the new CPU:
> 
>    CPU 0                       CPU 1
>    caches_clean_inval_pou()
>      isb
>    irq
>      preempt_schedule_irq()
>                                eret    <- context sync

Surprising to know that eret can execute on a different CPU than the
IRQ entry. I wrongly thought preempt_schedule_irq() is called after
the eret instruction. I disassembled vmlinux and saw the control flow
matches the diagram.

>                                kick_all_cpus_sync()
>                                  smp_call_function_many_cond()
>                                    this_cpu = get_cpu()
> 
> The other CPUs sync the same way. The IPI callback has no isb:
> 
>    smp_call_function(do_nothing, NULL, 1);
> 
> A migration without eret needs a tracer in that window.
> That's just sashiko dreaming.
> Jump label patching has the same window.
> 
> Drop this patch.
> Or send it separately to arm64 folks.
> flush_icache_range() needs a lot more eyes.
>

OK, I'll drop it in the next version and switch to the code you
suggested for patch 2.

> pw-bot: cr


