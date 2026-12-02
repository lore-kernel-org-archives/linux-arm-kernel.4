Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BFBE606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 11:21:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=y6TMiOsF;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ftoo+4WQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JVbWMs9gSc7vbuvTQYqAIqJLFuR8IrFOrMyhjGIOmrY=; b=y6TMiOsFNlRQPnlDQBt5u5jr0c
	066tSxuBIV0dPOZtXEPHyM/8tBC4+3Ti+4JnZQ9DEkrgtdgX17K+JNfSjhYaM/Nk/R4dzgKzwzF1E
	IizVIxaBB8MOJlqqWOd1i3iKK95cyuQ/xMOAYryESzfqFIuabO88KPDKbAJxwWUqkmmzvk935DNbR
	NP6Dl6JUgMSwH6VdVNdMRLlXiLOKECvW43WMttuDcv53D+vEXqwlA1N69HwglrNEZ1YdyFDLU38dK
	09+sZ+E62z9gN+Gz8NTf6gK0k7UDC65+y4nWj9lEfRlby0P32IpxVqqm5V8E3+poY9azKVYi8Y409
	D3BNMepA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYiOU-0000000BICz-0gbQ;
	Wed, 02 Dec 2026 11:21:02 +0000
Received: from out-199.mta0.migadu.com ([2001:41d0:1004:224b::c7] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYiOQ-0000000BICC-2li7
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 11:21:00 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=JVbWMs9gSc7vbuvTQYqAIqJLFuR8IrFOrMyhjGIOmrY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796210455; v=1; x=1796815255;
 b=ftoo+4WQ/GCzx/AHqnHhUuoyywLadbThVScpSFM/wBQjgaby9vqaddW0dcA9xk7qjua0/KRS
 iICFcTnkaoWReXJjcNqJrrTgmhV1g1vcWySc7uTFIIIudcY9OlPoMHiYDNbB0ShTBI7V3Yzw/K+
 q0oqFVHPukWs3hZtPwAZ1mUM=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 55a687f75bc59f6f;
	Wed, 02 Dec 2026 11:20:55 +0000
X-Mizu-Trace-ID: 55a687f75bc59f6f
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c35549daeaso4781e87.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 03:20:55 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF/HDCOeZtHNCdJYrncRNH8iITiM6eMAZN2OzXmRCh01fSaWqCa3ACvqVSRyMCJEIjEnrdevySKxVyNeulNo9R3@lists.infradead.org
X-Gm-Message-State: APuU4Z9pV1D0p4aMczAx3ZzDn9JdXivezhmwVxhQcDoE7BJW5Jr72HdH
	0+zexfKKw+s0ahUpSLPSIPUln/g4Pc9SeTCWSbc/W5ct3spViROv17EaT1SqdkmSxnbZnVL4nye
	I9mrpn5UR8XNrA7ArsJwT2tm7CUMP5C0wzOi9ltaA
X-Received: by 2002:a05:6512:b94:b0:5c1:a93b:13c2 with SMTP id
 2adb3069b0e04-5c36e1c3c52mr124807e87.6.1796210453979; Wed, 02 Dec 2026
 03:20:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261125-host_gicv5_fixes-v4-0-0469743c47d8@arm.com> <20261125-host_gicv5_fixes-v4-1-0469743c47d8@arm.com>
In-Reply-To: <20261125-host_gicv5_fixes-v4-1-0469743c47d8@arm.com>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Wed, 2 Dec 2026 11:20:17 +0000
X-Gmail-Original-Message-ID: <CA+EHjTyvA0z8eAb5iiN1_nxbq3d29G9_=T_HtZu3PGTUqL=N5g@mail.gmail.com>
X-Gm-Features: Aa3M54rzp-GcV-FOVp9hSfKTu4DPOMuDgvFNYSv54vfLFH_HrwlDQ-SecrXqyx4
Message-ID: <CA+EHjTyvA0z8eAb5iiN1_nxbq3d29G9_=T_HtZu3PGTUqL=N5g@mail.gmail.com>
Subject: Re: [PATCH v4 01/13] irqchip/gic-v5: Reject SPIs not backed by an IRS
To: Sascha Bischoff <sascha.bischoff@arm.com>
Cc: Marc Zyngier <maz@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, Timothy Hayes <timothy.hayes@arm.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Jonathan Cameron <jic23@kernel.org>, 
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_032059_167678_324D955B 
X-CRM114-Status: GOOD (  12.69  )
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

On Wed, 25 Nov 2026 at 14:40, Sascha Bischoff <sascha.bischoff@arm.com> wrote:
>
> It is possible to build a multi-IRS GICv5 system where there are gaps
> in the global SPI range that are not backed by any IRS. In the current
> incarnation, this results in dereferencing a null pointer.
>
> Reject cases where the firmware attempts to use those SPIs during IRQ
> allocation by catching the case where there is no chip_data associated
> with the irq (meaning that there is no IRS to back it). Spit out a
> warning about broken firmware when this is encountered as it shouldn't
> be using non-existent SPIs in the first place.
>
> Fixes: 5cb1b6dab2def ("irqchip/gic-v5: Add GICv5 IRS/SPI support")
> Signed-off-by: Sascha Bischoff <sascha.bischoff@arm.com>
> Acked-by: Lorenzo Pieralisi <lpieralisi@kernel.org>

Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>

Cheers,
/fuad

