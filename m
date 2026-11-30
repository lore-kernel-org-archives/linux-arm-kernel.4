Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CBC1606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 18:53:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vv7I5RPe;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=KD3z5Xa5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TgaFMloBuPSjNF85thzFEhzl5fjy71xGMnMfj1+YwAI=; b=vv7I5RPeomqCDulJsdhgB/a2PT
	jB8J/JcBjQKGf3oH+h2+eCHfaEyQVJnYC5Rgu25p350MzwcrLjO6M6pd84rWsCqWQcPSsnkZoBS7S
	FkgP6E6QshewjU5j6EowJaTaqVgD1R6+DmepzF94nm0pCb5Q/ZvccKlL/JTH17rZZqjdeokL1b/Wy
	1D/WL1CpEXCSSLh3JUGZwZWh6m+nYZpQ7297V9HdoIFyp0d/LJU0Y1Z3Ku69OO4lcft6r9ENExhVd
	/oiv+XnRtmvoscBBKaCDMTOAjzEsHZZjOWEPRzHIRgAqIFR/p1VRDETt7hBhIrnOHFnnD3IIzjTgm
	oFqP00Tw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY6Ut-00000005hY3-2Pu5;
	Mon, 30 Nov 2026 18:53:07 +0000
Received: from out-121.mta1.migadu.com ([2001:41d0:203:375::79] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY6Uo-00000005hXa-3p43
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 18:53:06 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=7oY9m/3c+3q8hqeL6SJJlEn7rsv6yaxXfNSj/3yZEsI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796064777; v=1; x=1796669577;
 b=KD3z5Xa5Asv6lllHuRZ+Pn3ron7TmQ3GyPeE25/X4rF7vARY63x9M+qoK0V2XseyvvBZ0MG6
 c+2zHikIqGgH00/QfQJNKDiFhgn/EN6vsWtPegg9+5ahZnAGA/qzR30N0ssffIpozMBlNvrCvao
 1bj/k+7qt/7QzOp7iFBY2A4A=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id f3cb28084c4e3d7a;
	Mon, 30 Nov 2026 18:52:57 +0000
X-Mizu-Trace-ID: f3cb28084c4e3d7a
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c00d7ac49dso61623e87.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 10:52:52 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEepKRCB/4aJdkkOP0PdhY0t9+qsnrqK41UQLIib3ZAsStSUQF7VBH3zKluc4m9lDB3GTra9FeP4wiWRd5DK5nz@lists.infradead.org
X-Gm-Message-State: APuU4Z9f8S8AijjQx27uMAKiBFMby64OI3XuxcIwqGxUx93RuODyK0oe
	Am3Ke0wbBqC5P6NeLtHVSAdiktua3LOtZGnbFeSbRGRIqJjJDg/kq39psjdjw45XaGI948XTo51
	ONY2RuEZSODW+EpcaR6N0Hyv2Y6UGEkRiU6hpZDoR
X-Received: by 2002:a05:6512:3d1d:b0:5bf:f0fb:2c9c with SMTP id
 2adb3069b0e04-5c1c8256cebmr1133154e87.5.1796064771048; Mon, 30 Nov 2026
 10:52:51 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130155710.2371874-1-vdonnefort@google.com> <20261130155710.2371874-2-vdonnefort@google.com>
In-Reply-To: <20261130155710.2371874-2-vdonnefort@google.com>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Mon, 30 Nov 2026 18:52:14 +0000
X-Gmail-Original-Message-ID: <CA+EHjTyLhgRx_akZHdDTbxbF5xPwR24nZhEUW4Dyegttf7haHg@mail.gmail.com>
X-Gm-Features: Aa3M54qXJu_3xh_ZxCyCWV4-8BAPfclXqiPiugi84dBrGAzRnC8LeaXWn0sm6us
Message-ID: <CA+EHjTyLhgRx_akZHdDTbxbF5xPwR24nZhEUW4Dyegttf7haHg@mail.gmail.com>
Subject: Re: [PATCH v5 01/25] KVM: arm64: Prefault host stage-2 entries on
 block split
To: Vincent Donnefort <vdonnefort@google.com>
Cc: maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, joey.gouly@arm.com, 
	seiden@linux.ibm.com, suzuki.poulose@arm.com, yuzenghui@huawei.com, 
	catalin.marinas@arm.com, will@kernel.org, kernel-team@android.com, 
	qperret@google.com, weilin.chang@arm.com, Keir Fraser <keirf@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_105305_144357_DC14DDF1 
X-CRM114-Status: UNSURE (   8.92  )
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

On Mon, 30 Nov 2026 15:56:45 +0000, Vincent Donnefort
<vdonnefort@google.com> wrote:
[...]
> diff --git a/arch/arm64/kvm/hyp/pgtable.c b/arch/arm64/kvm/hyp/pgtable.c
[...]
> +static void stage2_map_prefault_idmap(const struct kvm_pgtable_visit_ctx *ctx, kvm_pte_t *ptep)
> +{
[...]
> +        /*
> +         * Shared walks not supported: cannot rollback refcounts on break
> +         * failure.
> +         */
> +        if (counted && WARN_ON_ONCE(kvm_pgtable_walk_shared(ctx)))
> +                return;

Could this return an error, rather than WARN_ON_ONCE()?
stage2_map_walk_leaf() already frees the new table when the break
fails, and could do the same here.

Cheers,
/fuad

