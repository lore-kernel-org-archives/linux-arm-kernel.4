Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70025606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 18:50:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=g3S0Sf6f;
	dkim=pass (1024-bit key) header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=MKLFbDsy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:References:In-Reply-To:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gvuEUBdlnCtguS6+JFfoCzSWlGLWwZSqU6Iun+obYgM=; b=g3S0Sf6fZB6LmCS7aAXsYZ1U7B
	hAEAg26sJSa+WJyvcZ/g46LhsmsJnBzt5PDXotDkwiyemt+0HAHA91zEcQYGxpPO2nxaDw7qiP2Ml
	Q9EPHaqp94VPGYjZZjxHearNlQsqkBo74IQjctfQfAjuUiXZ8/KYHsWoAmOhowQG4hO5T5TW0fDZf
	JkBK6HWpVFTHpvRwmmPRdyOwiRiYsOq7DNTe5aO6k89qZ0vP1XVW3Mrqu2xmAlEJr1+t5brLhfTvU
	cAHnQz9VJ1jlcnHX7nDR5LNdRxQppowcpyvpaAMgGOPnGGXSm4Aboq/ahEpqQLoHHCyKokbAxUVUG
	QdZ1LAMg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY6Rr-00000005hGb-0CrH;
	Mon, 30 Nov 2026 18:49:59 +0000
Received: from mail-yx1-xb136.google.com ([2607:f8b0:4864:20::b136])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY6Rn-00000005hFg-3ktp
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 18:49:57 +0000
Received: by mail-yx1-xb136.google.com with SMTP id 956f58d0204a3-67da564d9f2so13990033d50.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 10:49:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796064594; cv=none;
        d=google.com; s=arc-20260327;
        b=BgFvTSpuhQ+JOCHod9Us7LLw3ZcfypfGFjyivs1V9s1r/2ekgJ6210qR34jqzL6OjQ
         lieyGVuzgvzjmQGIgwrX9G6oaEjPBE6w+G6FeNwWUs5TMkvcGLKnJ+2xyOW2lCGigI0R
         ga3qcieoMkWORmHC7YUOW6f1RSptbYrIQzUXaQcprf/mnDHu85ki46si/BZK0fsqxMW2
         iv9fo2Qkeng6sx9De4NasL2uyely1fLCeZDjBOeAY6rHraR/SxbTrx6CIIBQ/Fw7TeHK
         Qh8SPHeVAFIzKBKJw9b9F5Hne0+Y24H/8uehcbSZeAWQ1dwGEiw5dpBI9DKUlDyYymkd
         mDdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=gvuEUBdlnCtguS6+JFfoCzSWlGLWwZSqU6Iun+obYgM=;
        fh=XSVXqkCAWNTY4Upd/qiWoOLrCk7irtwvFpMk/iW1bbA=;
        b=muGsUwHYCFsqA6J6q0yIXXJ5dZzQv8RA92cYQyyDzlbk6WI6kZoSxEjfi43b9T8aqz
         NVEdu4guc5O9ZW9ouDqGdN4Sq66jBtS5lsZB0E7f+fia6esJPvK+Mj6AlURo/Ymtd3Kj
         mviDYt3AfhmhcspkvShMEytIeP7vQoBRl3SjfEmZU4o7Wwi93plvi1LZKEvtuuezi/3+
         7kTo382hYQqYXrHJ5fsbwldB5WLqivc/HSWzt/TtP124JgJm9J1hwLplz+R7hg8E0jd3
         4kXobs6EFHsiblGthMF+TJX+sfDa/grYbLpqpEKQlk8b4tARtXzlLW7NfL2P4QKWO5Vl
         6lhw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=certik.com; s=google; t=1796064594; x=1796669394; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gvuEUBdlnCtguS6+JFfoCzSWlGLWwZSqU6Iun+obYgM=;
        b=MKLFbDsyx/8/b7+qsT3Jn+Avhp+TQfxZtn/0aaLKfcMn6hRbfqlWzMb4udoHq4FLPb
         BsCZT8AKf1RS2ebdXVxq02+u/GzJCtCO2Wr8TFlQaSiveHS4Rs8xeOe6NGPR0k9jjC3h
         4TfOu3l2zEZuyIiis3AVe2/7ybyteBMu8uwQ0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796064594; x=1796669394;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gvuEUBdlnCtguS6+JFfoCzSWlGLWwZSqU6Iun+obYgM=;
        b=P5Hnx2Q7t1Qmlek9SL/HJqVKcp9xNwbuPVAe2EiYtYmUQfylRWSiLxRheC3pkpZJMc
         GPigKeMfSBFQq99oIAltZdhfePQXUit3nwLcGPOQ9Zj36myffcxlojxkHFJ0P62KXLGY
         NtZiY/fpW1UWT0quNo12V4zB9HrZBi13jeUKlqZog3BrySOwHdiNpoM56ilpBn9rHWT6
         YXtM93httdpi+72WrVZrhX5ZoHS4Jnq04bvkYQalQQHZKvFJO4djBKS9wnHtGOqFDR4Y
         dTgvbmrIQIR0X1UE9RtwggEiVxWHBHO4r2LInb12TD1eHuVgIWcWY4EbBit3Z03rS8Yj
         1TEQ==
X-Forwarded-Encrypted: i=1; AL+hErEfUXzrqUyHMKBmMg1jUEXSjFrk7gSBPJ1oPY1mKHYdnD7OMzqGHDgvBrLgYmbCN/eE/l61Yd7UliVTxCk2qPLd@lists.infradead.org
X-Gm-Message-State: APuU4Z9C4/POzRub5shEmjJlb6anWnc1PXEJog9qxGRdb4h1swQCEmQf
	1fPtAfZwvvYBcSoMArGE9TGWjUcFC/t1u7x3FLvNkxC1A/HtyQft0OYdQnZBqni0kitZDaOdSHu
	ostamxZAjcQRmi/7e8yfaYnTSSeC/MjkUN9e8Cj7jkeAHD6+NKDukdSoujQ==
X-Gm-Gg: AZFdTZcOwkmeHyrS2E7la9EP8N6Sz13Wdagzw5Z4Tl3pcz3KFg9eIAW6ihwwLQEatqf
	rR/AEBTiJ5fWh+mb5+lmmrkrVj9pEEYtc15YWYYYGtT0KUEBDJEGrOdmSesa3ktwAhPV9oMeIzK
	QYVzfZj9hjlDCdM11WOq/k1KYHSWtOhrR1gnKD8BdXrO7sOsJ5k6PPWt02YUufFpvbvsrU0FgTd
	qGKbgkx7WhUZwFxU6uY2zxXd52BSX4koJ7RhusGFPgUdopLyEioItLQTa3U8/eOWZNdKFELOWDP
	GypB01SNaWQ1kY/mNfZB8tEz6WNtYw4ni6trmQtKSudAkUWziQbF8Eh4JJ+TOojH5Ayx++R/R8I
	hmq41XWnFow2m7mQi6d6QQsOp19k7RwlSRkzd8nAZc3brZyNYcMhsxX1v4y/KMIW3YIoBhgComw
	f8GDnGu0NRj/y3oOkVSs9/B/p0LW42d9x4EiFhgJXUYOlKZXaz2kT7p2Kv2DPTdm2auVsYdzC2f
	zX5NsDrZkGX5KVlMfnBmxi9Gm/WqenNrQTD
X-Received: by 2002:a05:690e:12c6:b0:67d:b4d7:6351 with SMTP id
 956f58d0204a3-67df44b86fbmr16345498d50.95.1796064594467; Mon, 30 Nov 2026
 10:49:54 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 30 Nov 2026 10:49:53 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <86ik1exm5h.wl-maz@kernel.org>
References: <20261128-vgic-66-v1-1-42c9b298dd47@certik.com> <86ik1exm5h.wl-maz@kernel.org>
From: Dickson Wu <dickson.wu@certik.com>
Date: Mon, 30 Nov 2026 10:49:53 -0800
X-Gm-Features: Aa3M54rDwGRzAInxAhiQAv6xo5ZGhhZTfqsJbVRiQEzzQ5AE0LkrS-vz9_afrdA
Message-ID: <CAFaZ9eqn8egtLDD5L-ARiYyr=Buv_8ZzYdrobdTNt7g41H=EpQ@mail.gmail.com>
Subject: Re: [PATCH 6.6.y] KVM: arm64: vgic-v3: take an LPI reference in vgic_v3_save_pending_tables
To: Marc Zyngier <maz@kernel.org>
Cc: stable@vger.kernel.org, Qihang <q.h.hack.winter@gmail.com>, 
	Oliver Upton <oupton@kernel.org>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_104955_958066_2354E045 
X-CRM114-Status: GOOD (  33.32  )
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

On Mon, Nov 30, 2026 at 05:30 PM, Marc Zyngier wrote:
> You need to add a lot more about the way you have massaged the
> original patch and why it actually workds, because there isn't any of
> this commit message that holds anymore.

Agreed. 6.6 has no lpi_xa, so the upstream text describes code that
isn't there. v2 will describe the list-based version and why it's
safe: the reference held across the unlocked guest accesses, and how
the next entry is picked up under lpi_list_lock before that reference
is dropped.

> Then this code was never exercised. Unfortunately, merging untested
> code in this area is probably just as bad than leaving the bug
> unpatched. You really want to at the very least perform a live
> migration of a guest and verify that it works.

Fair. Please drop this version. I'll only send v2 after live-migrating
a guest with an ITS and mapped LPIs on the patched 6.6 kernel, with the
pending tables saved and restored, and I'll say exactly what ran.

Thanks,
Dickson

On Mon, 30 Nov 2026 17:30:02 +0000, Marc Zyngier <maz@kernel.org> wrote:
> On Sat, 28 Nov 2026 18:28:30 +0000,
> Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org> wrote:
> >
> > From: Qihang <q.h.hack.winter@gmail.com>
> >
> > commit f5b8f203bfc07a5a257dff859e66d2c500f9f509 upstream.
> >
> > vgic_v3_save_pending_tables() iterates dist->lpi_xa using xa_for_each()
> > and dereferences the returned struct vgic_irq in the loop body without
> > holding a reference on the LPI.
> >
> > The xarray iterator only provides temporary RCU coverage while looking up
> > the current entry. That is not sufficient for this loop body, which reads
> > fields from struct vgic_irq and performs guest memory accesses before the
> > iteration completes.
> >
> > A concurrent path can trigger this race: the irqfd cached injection path
> > (vgic_its_inject_cached_translation) obtains a transient LPI reference
> > via vgic_its_check_cache() without holding kvm->lock, vcpu->mutex,
> > config_lock, or its_lock. If guest ITS DISCARD then drops the cache and
> > ITE references under its_lock, the transient inject reference may become
> > the final one. When vgic_put_irq() drops it, the LPI is erased from
> > lpi_xa and freed via kfree_rcu(). Meanwhile, vgic_v3_save_pending_tables()
> > may still hold a stale pointer obtained from the xarray iterator and
> > dereference it after the RCU grace period completes.
> >
> > Fix this by re-fetching each iterated LPI via vgic_get_irq(), which takes
> > a stable reference, and dropping it with vgic_put_irq() on all paths.
> > This matches the pattern already used by other lpi_xa iterators in the
> > vgic ITS code.
> >
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Qihang <q.h.hack.winter@gmail.com>
> > Reviewed-by: Marc Zyngier <maz@kernel.org>
> > Link: https://patch.msgid.link/20260807025534.34125-1-q.h.hack.winter@gmail.com
> > Signed-off-by: Oliver Upton <oupton@kernel.org>
> > [ adapted to 6.6.y: pin each LPI under the list lock before use ]
> > Signed-off-by: Dickson Wu <dickson.wu@certik.com>
>
> You need to add a lot more about the way you have massaged the
> original patch and why it actually workds, because there isn't any of
> this commit message that holds anymore.
>
> > ---
> > This one never made it to 6.6.y. 6.12.y got it as 4000462866bc, but
> > 6.6 still keeps LPIs on lpi_list_head rather than the lpi_xa xarray,
> > so the upstream patch doesn't apply. The backport takes a reference on
> > each LPI under lpi_list_lock, drops the lock for the guest memory
> > accesses, then retakes it to step to the next entry and drop the
> > reference with __vgic_put_lpi_locked(). That's the same idea as
> > upstream's vgic_get_irq()/vgic_put_irq() pairing.
> >
> > Tested on 6.6 (e2bb30811e06): arm64 W=1 build of vgic-v3.o, base vs
> > patched, no new warnings. Both kernels booted under QEMU TCG with KVM
> > initialized. The KVM vgic_init selftest fails the same way on both at
> > memslot deletion, so it doesn't cover this path, and I didn't hit the
> > race itself. Build and boot only.
>
> Then this code was never exercised. Unfortunately, merging untested
> code in this area is probably just as bad than leaving the bug
> unpatched. You really want to at the very least perform a live
> migration of a guest and verify that it works.
>
> Thanks,
>
> 	M.
>
> --
> Without deviation from the norm, progress is not possible.

