Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09056606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 18:40:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Dt6rnfg5;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XaHB90S8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Sq6Ly1kqiRZ7hW/4oowINpH/NFiOiCNqEWgU3mqyry4=; b=Dt6rnfg5jkmkgVUaY3kk8Bmy7H
	HVF1gu41HmsITyUZadvRTZKj+IXgmRIXzMzMCvhQADVuXOyLQTrrVZZ2QcrbKOXRCyTIvvdG2+56k
	R8IWUglaSDne7lbXXrPt24Sus5K30mfCz6xctuCVsytx4oUXma7S96hh/1tbKVVZyzqc3dlZ/n40T
	6vSaRgLedt+IoAOn9XgnISIHJp0TjudJi1f8V9WwzWUZWfPrvzWpz7v7U0FXuRkIcNWQPJanuhudY
	EMPSR0UYeXy/GJBsttBLIDAbvdjzluIzz86yspVDQ4uj8e7rjN97TRRNruvHJhCBI8DwsDC3s85pa
	At5hRjUw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYSlf-000000096BZ-3oQo;
	Tue, 01 Dec 2026 18:39:55 +0000
Received: from out-56.mta1.migadu.com ([95.215.58.56] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYSlc-000000096AS-3kqY
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 18:39:55 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=Sq6Ly1kqiRZ7hW/4oowINpH/NFiOiCNqEWgU3mqyry4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796150390; v=1; x=1796755190;
 b=XaHB90S8ED+YjmCuAQkXR55A1cm7fYxeo4LSR5saqvjIaL4sPy/nL6fW8DWQLPDC/Xz5BAhj
 2grgtwu8LPFi20HyG5R5+lm175jeD+XD5tX6QwZTfRCjQmrsfA6sCBvgX4/vEISpCxswfkt0uGl
 wGRg+nymvOcyomJ1qYsI8gkA=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id dc9f10da122b7318;
	Tue, 01 Dec 2026 18:39:50 +0000
X-Mizu-Trace-ID: dc9f10da122b7318
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c35549daeaso341e87.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 10:39:50 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEOaoboT9dTSoooOF1soGFWCR8qlMRM/F6yxPPd06Dh1FPlXrL7wecRKaHSVPrgfj8pL8c9RKyL+032nX/uC6au@lists.infradead.org
X-Gm-Message-State: APuU4Z9bhu9lFJbq7WU9A70UoIG7/Wan04f2NganRsHt7Y/kCj2G51Qb
	zKSyS7rOGIdK2IDtCfQOYfx5CJZuGcuMFs6I5jUBoUkq4b+KdQEu6OCPhW0k4DWERJVbRRPx0yt
	Jel9eobVT2Y99S2ET2AKFw8UJm+3lmlFGFwCGcKwE
X-Received: by 2002:a05:6512:3d1d:b0:5bf:f0fb:2c9c with SMTP id
 2adb3069b0e04-5c1c8256cebmr1353275e87.5.1796150389585; Tue, 01 Dec 2026
 10:39:49 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130142534.219108-1-steven.price@arm.com> <20261130142534.219108-9-steven.price@arm.com>
In-Reply-To: <20261130142534.219108-9-steven.price@arm.com>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Tue, 1 Dec 2026 18:39:12 +0000
X-Gmail-Original-Message-ID: <CA+EHjTxyT-DCnDHhARddsFJhaEBCLFSMERYvCSpzaZiHrnh0vQ@mail.gmail.com>
X-Gm-Features: Aa3M54re0fhl46CHOrOPVvDfgEa2OEcUR4gLQBQfgYNywCGxgB2Q_ODgskSF9wk
Message-ID: <CA+EHjTxyT-DCnDHhARddsFJhaEBCLFSMERYvCSpzaZiHrnh0vQ@mail.gmail.com>
Subject: Re: [PATCH v5 08/11] KVM: arm64: CCA: Restrict Realm memslots to the
 lower IPA half
To: Steven Price <steven.price@arm.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Marc Zyngier <maz@kernel.org>, Will Deacon <will@kernel.org>, James Morse <james.morse@arm.com>, 
	Oliver Upton <oliver.upton@linux.dev>, Zenghui Yu <yuzenghui@huawei.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Joey Gouly <joey.gouly@arm.com>, Alexandru Elisei <alexandru.elisei@arm.com>, 
	Christoffer Dall <christoffer.dall@arm.com>, linux-coco@lists.linux.dev, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, Gavin Shan <gshan@redhat.com>, 
	Shanker Donthineni <sdonthineni@nvidia.com>, Alper Gun <alpergun@google.com>, 
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>, Emi Kisanuki <fj0570is@fujitsu.com>, 
	Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Kohei Enju <enju.kohei@fujitsu.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_103953_828124_FA05A83E 
X-CRM114-Status: UNSURE (   8.52  )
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026 at 14:26, Steven Price <steven.price@arm.com> wrote:
>
> From: Suzuki K Poulose <suzuki.poulose@arm.com>
>
> The upper half of a Realm's IPA space aliases its lower, protected
> half. Restrict memslots to the lower half so a memslot cannot be
> created in the shared alias.
>
> Keep the existing post-creation move/delete restriction scoped to
> pKVM. Protected VMs, including Realms, continue to reject dirty
> logging and read-only memslots.
>
> Signed-off-by: Suzuki K Poulose <suzuki.poulose@arm.com>
> Signed-off-by: Steven Price <steven.price@arm.com>

Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>

Cheers,
/fuad

