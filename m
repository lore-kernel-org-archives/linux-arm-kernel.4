Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA1E6606A329
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 20:42:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bcXB83IH;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ehIRk4Sm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:References:In-Reply-To:To:From:Subject:Cc:
	Message-Id:Date:Content-Type:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SVR7xA199FlN1QMFxJVLQrP+Rle6kBxZaD3Opp4+TE8=; b=bcXB83IHKW3TMTXBj4reV5X3nX
	9aPk1BAI0LOJkejlr05A9RzxD/my9H/gZOMoJzVUwVb12hNC9A6+WusyoyHGs6J8P5rVzRuZ2+ezj
	ux/+xw6cmmTpOAp9psuSFoycayB63D+Tj8VEfpWmX6/LjgVKQqJfwqvxv7kuU6AeLv4oq8FAW7e4U
	iJsg9+BsDvbfWX/2lywX0yKbHUglIYapabdJDXPIN0RBx96ekj0jlDLojGow07hgYp73zt8xU2/7I
	EG2OKrLi/nVN9bcgEgtX6leiT96MXR4uNJAiwzhKn96buyvxqzm2qAFH67z+Qq404TorEgqZpTIoI
	iAHgNX0Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbkyT-0000000GZUh-2So4;
	Thu, 10 Dec 2026 20:42:45 +0000
Received: from mail-ua1-x92b.google.com ([2607:f8b0:4864:20::92b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbkyQ-0000000GZUK-34cD
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 20:42:44 +0000
Received: by mail-ua1-x92b.google.com with SMTP id a1e0cc1a2514c-9906034086cso44733241.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 12:42:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796935361; x=1797540161; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SVR7xA199FlN1QMFxJVLQrP+Rle6kBxZaD3Opp4+TE8=;
        b=ehIRk4SmUnoN+avs9SHMmMrH4OnNffpxjhi71np7CFZlRec6Q9Rz66POEjJbAhwdcU
         9jJOph9MhmritC5ny6RRcw+aiFwvMoS8DINuueCUPBuqhY/44r7TPeYztC3BiCFLw7UI
         xrpUr/JJK/f7T5JKodnN45WSF979/vny4Ly6zs7Vfn410vZgv/VAeSn+D3eW1TXVHWsM
         LcGjTADcb+jfrY6MzBG9tPaZtYC/7i6TQzzZJtkTo38a+wVKgBe6U2Mk7l1tQBchxn4d
         NtI9qUstooRZLOaMKcYOITaYGhR1a2Yz1DVgIyuqpehRt+S5ne2TTeTn5IMykJiJX84e
         dlTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796935361; x=1797540161;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SVR7xA199FlN1QMFxJVLQrP+Rle6kBxZaD3Opp4+TE8=;
        b=MejLKJRax1v0yLRouMevbpS3f1lokCMR7BDuVdQA8xEMIm4FlaaHMyCvxCJxecELcF
         x4gj6saHLstNuE8H2y3Cl+aeNzLFImVjRa3ms0P3e52n286TUTD2aMP2+RZiDl4W5Bn4
         O0f+9EBOnUBYqEqNVrlPUP8j4+SqvRoMaFI8X1dfkmxbFkTc6AwFaCTW8TzprsYXxpue
         10+VozfsTA1BAPZwbwdqWv0II37UwEWDRxkyi/ZrGy8AsuzltKAunaKCjjZ8e9h8mZal
         u+RwfCAGSf66uHpxc2QuFjrqt33AaqRrygHDRKrx6/jY67VLzwsXRJN2XSbxbCmOi2tr
         VeXA==
X-Forwarded-Encrypted: i=1; AL+hErGFNqK6eafxLBbvllBwNhE6ngh2DzdQ5xl0iFOUjW0s+yYFXp6yusU9qpXIiSZtZ4MuYD550bli1mn/qMXe01dm@lists.infradead.org
X-Gm-Message-State: AB4q+uGQC8SY/DH7ZKOagKDyBZYeVgt56eL414NeTOzzSpFkOjRVqJjN
	qTrwCS4gQ0Oh8/DPxbXj8yOhPWXOgsQHYcsnw8bRVOKKW7Pt9Utdna+N
X-Gm-Gg: AZFdTZdfri0yIJarezPQ6p6vHnIOzFU5lmroDu/GRhtwBbBIzcbCkaKUwrrdTrXHnPA
	ymJvHWevZgfhtBYgeO/OZESYlvrxgFq4SW5ypP1OZCNow2O+vKrxmdAerdRau9KU3EwtZtmpPUV
	izreU5KE5chXGV6vIRAvstulZAECxCCtiKf4WLnYUeRWQvPCRKbzp0uJpUhH+nD0C+Y6WdgTrKD
	KS9p600JWYIBzjTUmawnk8N+SAU1fgQjDqRcg8C6bvUI/iBZtiOckuYtNUv5sViMp4KK8+YOH99
	b/TpiQkYhp023oX/Ulxsw+MaZ/byP9kqJ+KYgiFr9kdhZQdAUdO3ZVAukRYHnv3QSpFvj/JCn9c
	2yciaE8WIqnFzw/ZuJIzUpDmx02aPwxpOspA75A3CDReYUZAma1u9qbalc8LgoAYzCG2Claj3fZ
	EHj5TMnyCzcS0Ct43Y7gTw0vD5w6SaX9nnoVhRRF5lCKQ/LovOTHwLJdVzPU9ylUEitPehjYAQ8
	jvks8RJ9UQRNckYwRUBcyE/RwgThgWxjKYYp1E6XHzDLM0kl145BLVDeTVQdlWq6M/jYoVzwrDk
	EKXUI1vcZZoI93oiaIr4vCmSoO7Cgb/JWkc2MvMXGkG0DNIuUQofpW6zpeghUSMFCSCePENYOPT
	ljDgAu0cTWn6JcpHAmjtoOf0OcQP59rMT1w==
X-Received: by 2002:a05:6102:e0f:b0:79c:99ea:2c9a with SMTP id ada2fe7eead31-7db73067740mr323173137.11.1796935360629;
        Thu, 10 Dec 2026 12:42:40 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db72f12879sm134728137.10.2026.12.10.12.42.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:42:40 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 12:42:36 -0800
Message-Id: <DNHCF6T3UC1E.EYEELB7HPFZZ@gmail.com>
Cc: "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Song Liu" <song@kernel.org>,
 "Yonghong Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>,
 "Emil Tsalapatis" <emil@etsalapatis.com>, "John Fastabend"
 <john.fastabend@gmail.com>, "Puranjay Mohan" <puranjay@kernel.org>,
 "Catalin Marinas" <catalin.marinas@arm.com>, "Will Deacon"
 <will@kernel.org>, "Mark Rutland" <mark.rutland@arm.com>, "Marek
 Szyprowski" <m.szyprowski@samsung.com>, "Barry Song" <baohua@kernel.org>
Subject: Re: [PATCH bpf-next v2 1/3] arm64: cacheflush: Avoid migration
 between ISB and sending IPIs
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Xu Kuohai" <xukuohai@huaweicloud.com>, <bpf@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>
In-Reply-To: <1cf5a326c24d15fcebd1821878f1cc6b90647df4.1796919881.git.xukuohai@huaweicloud.com>
References: <cover.1796919881.git.xukuohai@huaweicloud.com> <1cf5a326c24d15fcebd1821878f1cc6b90647df4.1796919881.git.xukuohai@huaweicloud.com>
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_124242_799826_78134356 
X-CRM114-Status: UNSURE (   8.61  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 08:29 AM Xu Kuohai <xukuohai@huaweicloud.com> wrote:
> flush_icache_range() ends its cache maintenance with a local ISB in
> caches_clean_inval_pou(), then calls kick_all_cpus_sync() so every
> other CPU refetches the text. The task can migrate between the ISB
> and the IPI broadcast. In this case, the CPU that broadcasts the
> IPIs misses both: the ISB ran on the old CPU, and the IPI skips the
> sender. It can execute stale instructions it fetched before.

Not quite. There is no scheduling point between isb and get_cpu().
An irq can preempt the task there, but its eret syncs the new CPU:

  CPU 0                       CPU 1
  caches_clean_inval_pou()
    isb
  irq
    preempt_schedule_irq()
                              eret    <- context sync
                              kick_all_cpus_sync()
                                smp_call_function_many_cond()
                                  this_cpu = get_cpu()

The other CPUs sync the same way. The IPI callback has no isb:

  smp_call_function(do_nothing, NULL, 1);

A migration without eret needs a tracer in that window.
That's just sashiko dreaming.
Jump label patching has the same window.

Drop this patch.
Or send it separately to arm64 folks.
flush_icache_range() needs a lot more eyes.

pw-bot: cr


