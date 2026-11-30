Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34DB8606A320
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 21:03:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=z0FTKlDO;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Gwrhjkx/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=w7mEAJ8nDKZIh8vM6XZrklooQTHc1ZYf6+wl4zh8S7I=; b=z0FTKlDOcRtc0FrE3KF1QDD9Lv
	3awuxUZAR0uW1lgRdRb09W5MrqnDnFSPYTZfxIrFPjBSylA1rjBhHbC61n/tU15nhTpQ/D0xnnVuV
	xXefpHpCW+Wru2B7bdIrlC+T2wJlPMrbaA64ObkHi3mRUmGH9SZRGTn8yhYiQzF4pvUOBGLxgrUHB
	pFydbyYboZC5YZGiVXwK6r5LearWOKdZLWeXCtmo8t4/7m4ZDtPhpRyXNCuBNL2Xe7AD+P2CRKB11
	tKPF7mbYlcvS1KNPXN7Uz+2u2+7ECVETCW9UOCP+HhX5f7RwOpHDYYCwbyAai5NuRZWL/1twvI5wm
	wPoZ3IJg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY8WS-00000005qEd-1xfD;
	Mon, 30 Nov 2026 21:02:52 +0000
Received: from out-80.mta0.migadu.com ([2001:41d0:1004:224b::50] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY8WP-00000005qE3-2yix
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 21:02:51 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=v/eJUdGEO2QzYE27pJQVakBhmhmf/ap0E9kseKEVpQQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796072567; v=1; x=1796677367;
 b=Gwrhjkx/rN0u9v2AKfPldaAHIbjcxUgeLOdfdkRG015rw/9xqWnmMfOiBaI66gDz9I02Rz07
 WiVOfGz8h3f5HlMZTe3WGS1iT+KegTu5C6+5+yzP6Z2XcfL3e2B/01/Vng/3i7dsWbj5j4ZnVuF
 WyRUq7tf4DNoedRKhvvL9Hyk=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 30192a94a266a321;
	Mon, 30 Nov 2026 21:02:47 +0000
X-Mizu-Trace-ID: 30192a94a266a321
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c144eb2f43so59986e87.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 13:02:43 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHvozMKblOmjAu1+eE13JKvialU1UtGSGx6w8Ga7e2msi2s7AwSmcFgxouK1eqo3EMWukEbHjWwT9PwPNNSyRjn@lists.infradead.org
X-Gm-Message-State: APuU4Z+fpU3NCbpTAwQTSavzytTIL/q6ZUkcAfkfLTYGuLe4SPUB/gxV
	kPyCw0tt9XphkQz3KwFy8WLQEL+CIgUcMZ1j2Cm0WVxnZWyHJo60bDuPyqgrfr3hC5nBypGK5ml
	Iju3EqJXDzSMhpHiaObBdB/GQDzqgyDm379VrQ6jZ
X-Received: by 2002:a05:6512:32c8:b0:5bf:b994:6598 with SMTP id
 2adb3069b0e04-5c21a1ebb99mr1201097e87.6.1796072562033; Mon, 30 Nov 2026
 13:02:42 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130155710.2371874-1-vdonnefort@google.com> <20261130155710.2371874-26-vdonnefort@google.com>
In-Reply-To: <20261130155710.2371874-26-vdonnefort@google.com>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Mon, 30 Nov 2026 21:01:00 +0000
X-Gmail-Original-Message-ID: <CA+EHjTwnn+KoZ71UO9ZVRDfNyB8G+2AHupUSRK=kj6YOhJTqXQ@mail.gmail.com>
X-Gm-Features: Aa3M54rhEwIAigGK1tXPSwufVuVy2Z1FE2bxxBmm6xZshFcrEyaeFPKw_pNWFr4
Message-ID: <CA+EHjTwnn+KoZ71UO9ZVRDfNyB8G+2AHupUSRK=kj6YOhJTqXQ@mail.gmail.com>
Subject: Re: [PATCH v5 25/25] KVM: arm64: Stage-2 huge mappings for protected VMs
To: Vincent Donnefort <vdonnefort@google.com>
Cc: maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, joey.gouly@arm.com, 
	seiden@linux.ibm.com, suzuki.poulose@arm.com, yuzenghui@huawei.com, 
	catalin.marinas@arm.com, will@kernel.org, kernel-team@android.com, 
	qperret@google.com, weilin.chang@arm.com
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_130249_970488_5E393BEC 
X-CRM114-Status: UNSURE (   8.04  )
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Vincent,

On Mon, 30 Nov 2026 15:57:09 +0000, Vincent Donnefort
<vdonnefort@google.com> wrote:
[...]
> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
[...]
> +static int protected_pkvm_mem_abort(const struct kvm_s2_fault_desc *s2fd)
> +{
[...]
> +        size = s2vi.vma_pagesize;
> +
> +        ret = account_locked_vm(mm, size / PAGE_SIZE, true);
> +        if (ret)
> +                goto unpin;

I'm not sure about Sashiko's report on the locked_vm accounting here
[1], worth fixing?

Cheers,
/fuad

[1] https://lore.kernel.org/all/sashiko-outbox-241597@kernel.org/

