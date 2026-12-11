Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C42E1606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 19:42:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=b2G9aVhX;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WlI4L9xY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=tmLiay73sz4a2WK3+boxQsr0rse40OStBtSPB8LOr10=; b=b2G9aVhXAmOrg1
	59LpVFRWgjXsAl9+CN7BiwpAhDnE4hWBecGR/Dw9elULsqZICx1p0DKBGazTRAlt47Sm5Zkx6waMc
	FeC7+q8x0EU362So45qAM7Sk7yy8E/7lDHM8a/rFmXdb4nXE4n+DoM3nmof8f8wM5ggmQxh0stR/V
	WuF/DwJo3agTd4ylmHTouL3hl3XmYVm9X1RG+4QZHLXSrEwlD5wAD7tAFVYT2sNaxsSiRsRNSrkp2
	gWBibGIoY9BnrIQcFrpOYgPWZbDP5vHl+TLGEJ/KYlrn2d6Csote54uq/LyKeYuv2YW8jjbJiRpjW
	X+H/xi0jpm8ulspW75jQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc6Vl-00000001qD6-1p7t;
	Fri, 11 Dec 2026 19:42:33 +0000
Received: from mail-lj1-x233.google.com ([2a00:1450:4864:20::233])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc6Vi-00000001qBa-1BSd
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 19:42:31 +0000
Received: by mail-lj1-x233.google.com with SMTP id 38308e7fff4ca-3b008db1662so11469531fa.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 11:42:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797018147; cv=none;
        d=google.com; s=arc-20260327;
        b=ZdDAO/X1bznYlaFXX9Sn2BNflXl1KSbVCUuq0vbqMwdE56grCK8HA1ASxygiUC1drw
         4pf4nBnJMqtkNfI89USlw6kq1XUr6ZNbIuIR5ASGjPQWhxj1JeF09aL8V/F0mdQ2g+cr
         s85E+6p9685MuEJaV6jM5ZviKqoDDioOHJtq6cKQMC/ahd9MLahUrUfZlXmFS+OeStN6
         K5LJu0GE4jEj2czahT3+HO2OQrOsJC/LMUR0UHmuT0EzZrWosYAyqy7i5+ruNC4oRvos
         MHyuntgJKjVkuBlsEKM3fVOnTCB+X3z0C0hR7JeuK08gnAv10gJax7FJD4fHYR6KJ0vR
         PTHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tmLiay73sz4a2WK3+boxQsr0rse40OStBtSPB8LOr10=;
        fh=jej7zAHuSgL4ghGyph6CsjWOyk4DWkq7XugyC2JXnMc=;
        b=rmmVP3vc8fBrUv8xIRzDfvPwBglvsjsW8+KXWVPEWrF9K2J8HrLv1F4JL8yoXB5aDM
         Vj1+0xarEwm3VmAZ2K6TXxiItLhX8S5/peM105Pc2D/sufJQ7KQJkH5U1QNYSBWVvVGG
         ADpnPou3i+E+BrdB2uHRT0wRILGgNKwVsAdqw2wYAUuKu8+udATfDhRnJQsZVmIDjrLy
         Ykf4/9zlXq1fhDNAAWQu1G4VlAVtAsXMt9F5/EMvJ/RRjzYF553tRMHAdQdrREaB9BwV
         7dKqBIX4bFZb8ceIi22s6TE01Hr2+ryQe+/TcPmRluLeMx/XC8jkQw+xtuxT31hmSUP1
         zPTQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797018147; x=1797622947; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tmLiay73sz4a2WK3+boxQsr0rse40OStBtSPB8LOr10=;
        b=WlI4L9xYOvbgjSs2EOwEfpa6Rv57g4CheQB6/CLaxNIlAjpFqg4wdrV1uIgAqyf8rX
         WZ2eI3LgcvmFNBYWez2stHh2Cli/gJ8AI57jU6QKK3XXi4jiiBim3oMoxSRU1DbvG5WY
         UqMLZ20Dk8EzKtJnPdQ9POPB7vSEBDXiZjtOrOK9nD6VWoGnazW2qgcBJ4pxjh7B1Gt+
         oCoOgoA6fBRucs6zSgMIkykRsKmopQXa3V7DrruXMxlPEJPDvaK2RBnk1PrxhOzKibsj
         LLhnkprnum6T4PJ7X0VCQ5isSUw7K1MOU2zHD7/H72yOvnd8+NtEV/BAyhBeIOkBujbg
         XofQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797018147; x=1797622947;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tmLiay73sz4a2WK3+boxQsr0rse40OStBtSPB8LOr10=;
        b=tgPFHb7EsHFEBZLdS/s1WPzAZHSfOnRa9h+dSfpW0X+EXB6CPoYmivqKHzAVOVLYUv
         d9ZjWYj8I6ivSHkuJyV5Lf7wOOsmDPZjaGl1+DjBxTLesa3mxUmY4Xu3XVZtegKcIm5K
         dOVgRCFBtTynbYo4B5/t/wBc8GS+ibZQ65I7ySKe+6f0OvsBLBTKdvvTppANVpYHxlvS
         vgv+uCvsRj7tvxG+LLGIH4lVw8zrb1FpML3R3zoax0Fdp8DnihQpIl+q0HLmx7UTMPIK
         fPTlvjoQSkK74oo+IfMW99FveG3JBH9BOD/55TRXkescwutNeYpvmp5kpXNOABJPBcCD
         rqOg==
X-Forwarded-Encrypted: i=1; AL+hErEJIYGawmSv7bVyGBmRRXKxifTqGxzwB7F5EurUV56cOY8EOz35JsyDUEvQ1QIHeEKhqRMTNdfGfDbnaXhKrHEn@lists.infradead.org
X-Gm-Message-State: AB4q+uHF53hlv24O5PcTnt1IJt4BNlUFLOt1XHiPAkyKNQ/GzKtc+yoY
	qUyeZ0J0tobauh0coOKTFelrLz+j2Id5M7yGkpmW+c9Hzf8m5tOrW2OM6q/Tf4IxP46NOIM3ys2
	aU6EVe+gT5npscMvNuNqHFKHu9Bb5O5tOFx9DMZvI
X-Gm-Gg: AZFdTZerLZ4fIcIbIYENKWBMMteEISpJVfQrdfz65asCZL1ObJBrDdt4tg3obvOHymi
	ZkgEpsDRcsKg+IGgCXYge2bcudK8ULbv4pNCepsbKwMeJ+WUvalV9algcrkuH/R2kqYpvggouHI
	TfqxPjy8ahC7HTkz2Lc1g2q9v9if63RVA3HnJ9mikBDV+VFJ0Kd9a+ZuCfBvSphux7QfodOIEom
	PygVc2+mN+6olwEKotp/akP4lL41FJXH1HmngAZ0muoA+N2KCUW34WQOqp3a+C2QEAwVlgrNnfz
	1YNqzjomGtz6Kc57P+RGJUvIEgSoxFT8qhvs2rTSFwqNJ0sCkyKnTtKply6rlHE1RyMoUUjJxSj
	vVlxwUyXDN+UfHJubQ2MpnhzorS3jaED0XJJp8Hhp+3ERuWGyoPGo8BQ7ELokKu96QPrDrI4BlZ
	ZwK/QfTQR2lhrOGtTJhcvc3ApZFeGnMn41wMu6RUBhBenn
X-Received: by 2002:a2e:a903:0:b0:3ae:25c8:dce3 with SMTP id
 38308e7fff4ca-3b4115bed06mr587911fa.0.1797018146708; Fri, 11 Dec 2026
 11:42:26 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211002150.826553-1-nilayvaish@google.com> <axw2cp8WM4Pohou_@arm.com>
In-Reply-To: <axw2cp8WM4Pohou_@arm.com>
From: Nilay Vaish <nilayvaish@google.com>
Date: Fri, 11 Dec 2026 11:41:50 -0800
X-Gm-Features: Aa3M54rauu1VckkLERUdyzxT08waRmlc9hrxmf5N3zWbZZjvqMMor1UGOtoordE
Message-ID: <CAJm2bjo+bvSHqb-+JJxMbPiGfD=vRNqng5ojfGjG-CyWMB9utA@mail.gmail.com>
Subject: Re: [PATCH] arm64: hibernate: save MTE tags for all pages of a
 hugetlb folio
To: Catalin Marinas <catalin.marinas@arm.com>
Cc: will@kernel.org, mark.rutland@arm.com, david@kernel.org, 
	yang@os.amperecomputing.com, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_114230_353600_E14DD576 
X-CRM114-Status: GOOD (  32.21  )
X-Spam-Score: -17.6 (-----------------)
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
X-Spam-Status: No, score=-24.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 9:44=E2=80=AFAM Catalin Marinas <catalin.marinas@ar=
m.com> wrote:
>
> On Thu, Dec 10, 2026 at 04:21:50PM -0800, Nilay Vaish wrote:
> > hugetlb keeps its MTE state in the folio flags only:
> > folio_set_hugetlb_mte_tagged() sets PG_mte_tagged on the head page and
> > leaves the tail pages alone. swsusp_mte_save_tags() nevertheless lets
> > every page of a tagged hugetlb folio fall through to page_mte_tagged(),
> > which tests the per-page flag. That is false for every tail page, so
> > only the tags of the head page are saved and the tags of the rest of th=
e
> > folio are lost across hibernation. page_mte_tagged() also warns when it
> > is called on a hugetlb page.
> >
> > Decide on folio_test_hugetlb_mte_tagged() alone for hugetlb folios, and
> > use page_mte_tagged() only for other pages.
> >
> > Tested with QEMU (virt,mte=3Don) by hibernating to disk and resuming wi=
th
> > a tagged 2 MiB hugetlb page mapped: before the change the warning fires
> > and 511 of the 512 pages come back without their tags; after it all 512
> > keep their tags and there is no warning.
> >
> > Fixes: 25c17c4b55de ("hugetlb: arm64: add mte support")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Nilay Vaish <nilayvaish@google.com>
> > ---
> >
> > Notes:
> >     This patch was written with the help of an AI coding assistant (Gem=
ini).
> >
> >  arch/arm64/kernel/hibernate.c | 10 +++++-----
> >  1 file changed, 5 insertions(+), 5 deletions(-)
> >
> > diff --git a/arch/arm64/kernel/hibernate.c b/arch/arm64/kernel/hibernat=
e.c
> > index 8c39863d2d63..763ea1497ec1 100644
> > --- a/arch/arm64/kernel/hibernate.c
> > +++ b/arch/arm64/kernel/hibernate.c
> > @@ -286,12 +286,12 @@ static int swsusp_mte_save_tags(void)
> >                               continue;
> >                       folio =3D page_folio(page);
> >
> > -                     if (folio_test_hugetlb(folio) &&
> > -                         !folio_test_hugetlb_mte_tagged(folio))
> > -                             continue;
> > -
> > -                     if (!page_mte_tagged(page))
> > +                     if (folio_test_hugetlb(folio)) {
> > +                             if (!folio_test_hugetlb_mte_tagged(folio)=
)
> > +                                     continue;
> > +                     } else if (!page_mte_tagged(page)) {
> >                               continue;
> > +                     }
>
> Thanks Nilay. The hibernation fix looks right. The bug goes a couple of
> years back, so I think we can leave it for 7.5.
>
> Reviewed-by: Catalin Marinas catalin.marinas@arm.com

Thanks for the review. 7.5 sounds fine to me.

>
> While at it, could you also have a look at mte_dump_tag_range()? It
> seems to have the same problem. It saves the tags for the head page but
> skips the tail pages.
>
> There's a similar check on the !write side of
> kvm_vm_ioctl_mte_copy_tags(). It gets the tags right for a tagged
> hugetlb folio but for an untagged one it falls through to
> page_mte_tagged() which warns. That's just a warning in this case, no
> tag loss.

I will send two patches to fix the two functions you mentioned.  I
also went through the other callers of page_mte_tagged()
(memcmp_pages(), __access_remote_tags(), copy_highpage() and
arch_prepare_to_swap()) and did not find another place where a hugetlb
page reaches it.

Thanks!

