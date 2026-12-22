Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4D96606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 13:54:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qMNxooZy;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sU29ghnq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5YFl2dJfHKKEGbUvpwPhXsMJ46Mc2wW8D1Bde1m7z8w=; b=qMNxooZypmLIB0b+Ow9L88Jau/
	zxVK9ETO3R4t/s92QSkNQu0WMBcfpd/ptpXOqhDTimRCTgby6oeUDDE79NUU4G/8PevNCLj9jGgX8
	MuUiGGCCv1RClKC2hWOxcmNAV24VuShhDA+HkUm/tRTV52swoR7hIQ3tdHvJvQoNsnBum6CBIu4VF
	k7kbxAQTsu5aeTOGbjG7g4Hm7yah0AEW54d1JgHw/dPJvKQjCHQH7aFbyXPyQPqRwYD3P23cQBazE
	Wv3tmZ4wP6j57jV3y0mNP0/UHlaJ8VclkzVaqldQhRwwuN9JzL+U6aqs4YNDwtSwlfD/qRHFIFMHM
	PUTlZZyg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg0Jl-0000000Ap2F-2Pq2;
	Tue, 22 Dec 2026 13:54:17 +0000
Received: from mail-yx1-xb129.google.com ([2607:f8b0:4864:20::b129])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg0Jj-0000000Ap1J-35Rg
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 13:54:17 +0000
Received: by mail-yx1-xb129.google.com with SMTP id 956f58d0204a3-6821b81b5fcso28890d50.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 05:54:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797947654; cv=none;
        d=google.com; s=arc-20260327;
        b=HUOW9CJtCGcBtHcdNelz7XsKyUgoQzkN5w9Y+mL5E2sVXsEvJdVYC3GOHfDlIc82jj
         6fO8lNp48QRwbnewE8sNHY3jRk82lkdqDCC6cOtXAN88zplACpzfpdFVKp9FrFDXgiqw
         MUqRF6FH268/K3UvThou+CwZzytespcALGEu3g/aajEw9aWHVW2LdjrZYYg4dRvrHEYH
         0Byjx9rne1UbjAfCRanMk6ufQzIfWpArehz5uo2dQJYltLfezymPsB8ztBr929LedvSy
         8AIopiJ24Qlm/ZTm1fepJC1L6KJ/CaobfvOSksMUUaD/xv/OCKSwxiDY1rSA8uDW+tS3
         9W7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=5YFl2dJfHKKEGbUvpwPhXsMJ46Mc2wW8D1Bde1m7z8w=;
        fh=KWPM+VQH+Zw8ltSRyafqKC4oL8tuMaq6CUHqYFe6V24=;
        b=DOBgCZsgNZ2pKgZTLNTOH8iBoZ1vzcmoV858PZVZ3iCQw4SzkVtg+IR17nGDCXdM9m
         sR6LwzQrSXxkHhYpl49ioIHOUNv3GjOCLNR7I0fk3Jq2eYRFLMVIGHtPSW/1rt7RgPQp
         1YMFJvXQ+4PX/f1fnrwMvZsqGEOL/dLOst+I+cPcz+X4W7C3/+Z/lXWv2w7N/nN4iN5G
         asjOlgTY83y6cyjyiBJrPs1n5MpNmcMs39mmFOzRXIhKWAaeQF0tDSVW4hmWZJq48hcb
         EHHb4w4HxJgyL4GQ0E8c0PoFyhQKg2e5uX5aGH9dpzz1Ae3T3VLwVD5pVavnbJYTZKxB
         tLbQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797947654; x=1798552454; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5YFl2dJfHKKEGbUvpwPhXsMJ46Mc2wW8D1Bde1m7z8w=;
        b=sU29ghnqDolWPSUaw9KdDCK2gfYxqz1mG/Tgd1fBwiDJo/1iY51mjd4RWdNxwJg0hA
         XfA902DTgWYGJ2CDRedNrSf8Sqr4f4TEYCU/nwNnZqu/OGhFIfFeQDnEt8POtrF6CWwy
         V+Af6F+dUlrq96HlEYj41AU5QgfPLTIOGnw7JRjILNps+H5h4FjUhwHVCzXZPvtQ1Sej
         0/WY88fRCcUwkS9+A8Hnkdbz8uR/jCFlAFB20EID3bkrZFzrRLtbUtbwjztvd2Rg2mtH
         8MP5iPfWBAQ9GDtzf6mO9jQlUooE15trw+CfXnB4PYb03Zu1MvesbIp26rYi+SEshZdd
         EX6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797947654; x=1798552454;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5YFl2dJfHKKEGbUvpwPhXsMJ46Mc2wW8D1Bde1m7z8w=;
        b=MsKB6w8mtYszfmVDd2Wv+qMY03L3ztEp0UOexccfVnzI/6OQCO7OX6/seRlT1FIw1Y
         ZNM5WWIDWPRuGpUVrqlpY1XfMPan5cFSX4f6kASEcM4x7rZflZQsTzvOsLgTN4FdHTIH
         MyrpkYrtk5Vh54NrHGWzsnpovSz4emG+kuahayNOl0cAFfw251kBRxKzG3hwYY4gb06Y
         R9Z6s5c5jbM9rgR5P+3YHBguQTby8bAfsLY7rnbZd4R8GZQMQkX08zYDsYzeAgDz1NZG
         5mlDjucWAWgZQkkcNS56E16obuxlzcvL2kWUFy+rhiQkbid5to3nKWuQerFDJTcKO2pD
         Y5sQ==
X-Forwarded-Encrypted: i=1; AL+hErGBzQLXKpjWKSb5hJwzwxAE/KJW/uFCoAmy4aI5XI1KZzdk9OTE03ZQA4zv/8fKbZ8yFNhdS9Hq/dAzFhP2EN+C@lists.infradead.org
X-Gm-Message-State: AB4q+uHQDvdvc0qnmy0xZnv6xGdzmMWSkdmv0ulRRifpqdvfvKjTQ1LJ
	V4t1HRnaOkiZxLb6XVkpZhF5rMCuE+GMONLv7157P4EcRyutHxtFLSQPcz2aTsQp6cIqi2+BeKJ
	8lSBhNrYMNiAErh6saVmVvxM3jR0B9o4=
X-Gm-Gg: AZFdTZfdkEkfLa1xImz5ddB35Bur+2TKfgtzfRWSBflr9iqrSSo07jKd220zVfV2AZn
	WiDCo099ufiWhlpyLxr8wr7lndZ42S7x8ZZC9Qz8/8KcuT1V2A9xmUVl7cSBORPjctFRtbMfPOi
	lvOuz38i9JPq9AjO30I7ibLZAOWgJ8v9y4O1A8qIKWNTmiXtQQ39Sj5ziVHspQmb7yhbqZuxN3/
	5KIOMpHyG80Psbzl4J4bjekQm+iv8Q9vnqZnnweMmoQMccxiVawSvkRqEtxhIkYGBGk2204Z4mY
	fr4wIJmSvuP9Z5hL8J2VOP2ncAN7UdrZkll2Dt6X6Bi83STBH56/4o3oLXP1+YvRS+nzHndUnpo
	llc0rrYx5KP5ZKGULfnTCNNHvMUNqQJsNWR4Mnm05qWunJiOQJ+T91fnG
X-Received: by 2002:a05:690e:47de:20b0:680:46e4:1df with SMTP id
 956f58d0204a3-6820eb2200cmr500756d50.21.1797947653925; Tue, 22 Dec 2026
 05:54:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261220153856.26124-1-davemadmaxxx@gmail.com>
 <20261220153856.26124-2-davemadmaxxx@gmail.com> <e7d18835-3006-4125-b5ce-54a454984e62@app.fastmail.com>
In-Reply-To: <e7d18835-3006-4125-b5ce-54a454984e62@app.fastmail.com>
From: dave mad maxXx <davemadmaxxx@gmail.com>
Date: Tue, 22 Dec 2026 10:55:22 -0300
X-Gm-Features: Aa3M54oAj5JAccGyHFx15jhdoPspN-oQ3F4XucbYPsnklSn1z-O8SLu3T0nPlQM
Message-ID: <CADy8qZhQa+Fvhf15q4RfEKDz8Jr2-Z-meTsWocVie=NiQCpULA@mail.gmail.com>
Subject: Re: [PATCH 2/2] ARM: shmobile: sh73a0: check ioremap() return values
 in smp_prepare_cpus
To: geert+renesas@glider.be
Cc: magnus.damm@gmail.com, linux@armlinux.org.uk, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-renesas-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_055415_785350_55376CE8 
X-CRM114-Status: GOOD (  31.40  )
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Geert,

Thanks for the clarification.

Static analysis flagged the missing ioremap() return value checks.
My intention was simply to improve code robustness.

Other maintainers have pointed out a similar limitation during early
boot. I now understand that if the system is already compromised at
that stage, the patch does not provide a meaningful recovery path.

Please drop this patch.

Sorry for the noise, and thanks for your time.

David.


On Tue, 22 Dec 2026 09:31:21 +0100, Geert Uytterhoeven
<geert+renesas@glider.be> wrote:
> Hi David,
>
> On Sun, Dec 20, 2026, at 16:38, David Maximiliano Hermitte wrote:
> > In sh73a0_smp_prepare_cpus(), neither ioremap(AP_BASE, ...) nor
> > ioremap(SYSC_BASE, ...) is checked for NULL before writel() accesses
> > both mappings.
> >
> > Check both return values, unmap ap if the second mapping fails, release
> > the requested boot memory region, and return early on failure.
> >
> > Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
>
> Thanks for your patch!
>
> > --- a/arch/arm/mach-shmobile/smp-sh73a0.c
> > +++ b/arch/arm/mach-shmobile/smp-sh73a0.c
> > @@ -53,7 +53,16 @@ static void __init sh73a0_smp_prepare_cpus(unsigned
> > int max_cpus)
> >
> > /* Map the reset vector (in headsmp.S) */
> > ap = ioremap(AP_BASE, PAGE_SIZE);
> > + if (WARN_ON(!ap)) {
>
> Please do not use WARN_ON().
>
> > + release_mem_region(0, SZ_4K);
> > + return;
> > + }
> > sysc = ioremap(SYSC_BASE, PAGE_SIZE);
> > + if (WARN_ON(!sysc)) {
> > + iounmap(ap);
> > + release_mem_region(0, SZ_4K);
> > + return;
> > + }
> > writel(0, ap + APARMBAREA); /* 4k */
> > writel(__pa(shmobile_boot_vector), sysc + SBAR);
> > iounmap(sysc);
>
> How does this improve the code?
> If any of these ioremap() calls fail, the system is dead anyway, as
> it ran out of memory.
>
> Gr{oetje,eeting}s,
>
> Geert
>
> --
> Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org
>
> In personal conversations with technical people, I call myself a hacker. But
> when I'm talking to journalists I just say "programmer" or something like that.
> -- Linus Torvalds

