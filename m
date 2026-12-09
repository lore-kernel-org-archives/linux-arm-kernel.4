Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 595FF60A2605
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 14:53:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=scAeBt4J;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JmMjnyEh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0Ro3VAXec/a/pbycHT0fToOAlhVOsDjNIjxsK6x7Do0=; b=scAeBt4JHm2Jcqhwtl9c/OmxQQ
	QwTvXyLMqHkLwNu+flk/PhoEIw6Yl6OeYLcjk90mqoY3pAeY5F5mid+U166vcPEikvN1/2GHWINwA
	g3dj/xLL54nHZxSMydLCbd8Sdveqdb8Is3FYVmy5rxXcdfbFqE/IzSrmH6iSywv/DgPT4M/uR8gNp
	rd2Jpo0Uvor4arZDLjMcOkSuuG/BYBai45vfWBycZYmHr/C663FaGQ+42uMlT4YDWqw5DBILjx6XU
	amvXpx9NI/qtF1h9zVvyTBzfJwMxpAEOWM7uRCrFjo+Q34cDn9sBBMxwSE2k66kUGJy78woDP+X1d
	RMSUy6ng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJ2z-0000000CLpW-0ism;
	Wed, 09 Dec 2026 14:53:33 +0000
Received: from out-42.mta0.migadu.com ([2001:41d0:1004:224b::2a] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJ2w-0000000CLoJ-1t1p
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 14:53:32 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=0Ro3VAXec/a/pbycHT0fToOAlhVOsDjNIjxsK6x7Do0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796828006; v=1; x=1797432806;
 b=JmMjnyEhokuHpcHX4f4fnvid3vzHBwXYsQhhrd8WEoLhJZ5mNRBl88h4HoLhUgx5ZAK6arue
 ohAvzrLvNR/2fon8khpY6+NdK9tqjxIAH+w9xNkIOhZGxe3pMdZmYvDWq913R8Th3cJ6kfoawQ5
 K0epQ/+kZp7lKhaGe00NKPiA=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id a2a8bf4fbd9044d9;
	Wed, 09 Dec 2026 14:53:26 +0000
X-Mizu-Trace-ID: a2a8bf4fbd9044d9
X-Migadu-Flow: FLOW_OUT
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6ba4ce91e21so10752a12.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 06:53:26 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHzNTqnuakLuRQu2W6otfke25k1m/hbLBDXTMo4EB6n4vZ/huu/X9TFmajloWo44COvuicyGZLImp43jLgVCSrr@lists.infradead.org
X-Gm-Message-State: AB4q+uHvOzzm8sa+8V5whH5N7JGgFt6bH8YhxO4alT+KLCZBZDFnEoSy
	rFBNEj1/oRKQLTeqEE1+QjfONNx64XEUjh7RpmS+uT93v+JavlhGFphWLPIvxjBe5BZ+JaGx04j
	yPeMMIYx+nAdd9YerBAp3OK2JzC58pVhyD8d3CB4O
X-Received: by 2002:a05:6402:23c3:b0:6bb:c9ea:bb82 with SMTP id
 4fb4d7f45d1cf-6beed037b27mr45821a12.2.1796828005496; Wed, 09 Dec 2026
 06:53:25 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260928152507.2116110-1-fuad.tabba@linux.dev>
 <20260928152507.2116110-3-fuad.tabba@linux.dev> <axlmAlb8ILqZKDph@gremlin>
In-Reply-To: <axlmAlb8ILqZKDph@gremlin>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Wed, 9 Dec 2026 14:52:48 +0000
X-Gmail-Original-Message-ID: <CA+EHjTwRxpe_8dWhuLfrGWf2Q3s1Yn12Bx8ZKgTd3fLk8F3MgQ@mail.gmail.com>
X-Gm-Features: Aa3M54qgXjQcVNAtotTtPZ4YAQCe7LBzmv6_zN4oN1EoiE3llxn1LVy0z4IPU7g
Message-ID: <CA+EHjTwRxpe_8dWhuLfrGWf2Q3s1Yn12Bx8ZKgTd3fLk8F3MgQ@mail.gmail.com>
Subject: Re: [PATCH v1 02/10] KVM: arm64: nv: Don't WARN on an invalid VTCR_EL2
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, Joey Gouly <joey.gouly@arm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Steffen Eiden <seiden@linux.ibm.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Jing Zhang <jingzhangos@google.com>, Karl Mehltretter <kmehltretter@gmail.com>, kvm@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_065330_649284_C58C2EDE 
X-CRM114-Status: GOOD (  10.89  )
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Lorenzo,

On Wed, 09 Dec 2026 14:40:56 +0000, "Lorenzo Stoakes (ARM)"
<ljs@kernel.org> wrote:
[...]
> I think Mark said he wanted you to split this up, but since this is easily
> repro, could you possibly prioritise this one and send it out separately as
> a single fixup at least to address this since it's quite easily repro?
>
> Feel free to add:
>
> Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
>
> To it.

Thanks a lot for testing this and for the review. I'll send this patch
on its own soon, and the rest of the series in the next cycle.

Cheers,
/fuad

