Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF40A606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 10:43:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cStTx211;
	dkim=pass (1024-bit key) header.d=nearthlab.com header.i=@nearthlab.com header.a=rsa-sha256 header.s=google header.b=IMxhzYsI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=rAkvEZjvCtq5uxQHBuyfKB9giagLv8QDBYx/3sM4LmM=; b=cStTx211fl9bY2
	+05JwjTORERAO/2YVGhzzagaa3zXK1kiV0pzot9Xa1+T9M95+WHD0DuB9wxUV/EuqfyQMNvJ3n9hf
	foAxZSiuTBUpMnWRu8RDNWxkjw9pkVvcjuKH1TUyTgUrfqEeIocgnnhzsfrxCu/NgsKe1zMPdMCdl
	RYyhtnxuFvBm+CaVbLK1qj4HrGEgggay83rStUAnBW8QGJDaVSgLX5eU42B9tXBYydoXB/GmfGrdN
	aRtcoz/SSJaQXh0CgLJQftHi2myBFqBVuBu7AMB3WmchUMzv8pnSk7xmnAxHyscfiRxWTYcekzndG
	jkdXq3n1z949yIjQB/Ow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLKr-00000007Rn8-25zG;
	Tue, 01 Dec 2026 10:43:45 +0000
Received: from mail-pg1-x535.google.com ([2607:f8b0:4864:20::535])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLKp-00000007RmE-37RR
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 10:43:44 +0000
Received: by mail-pg1-x535.google.com with SMTP id 41be03b00d2f7-cc4aa18f9afso4643107a12.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 02:43:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796121822; cv=none;
        d=google.com; s=arc-20260327;
        b=kNepKzlUDxVmPyOx1dr2bHWsF+csSVWAjGBKbqy1SPxVOIhhDzrnieSVTzjlGH3EyF
         DtTmp96JdNYHvYjQW8xOwYPBcIkYxOqGEQiU9+1dY5unIYl8jcnqLnD7Tlgc+ouULyqI
         6PbkCN7KtkTkvA5V9H1keJowC0h7+3pkmrLGgRiJz1AFS7/Nj9VL/pYG1bd6NV1zE2O4
         ccW3VpkXrkSEEJmkJG6zMRMJ1gbZoiJCkPSl4UmpeAXp1Tpl3fnwB1coJxWK4l/PBOJF
         7teoDhWgZ2dGj9h21900+0NTiPjdw/CdjFJ6Eeq9uevN2vzSvT5xbHWm5A1PzIUIA5T5
         wqMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rAkvEZjvCtq5uxQHBuyfKB9giagLv8QDBYx/3sM4LmM=;
        fh=46iccrDyBZghe4qOEl2gpxfq3dB53HViZ976bxded/s=;
        b=T45Zn3Jc5mWDR7xPyfeFbY6ljfAnuegggWMKgFf04SDdQOwh1gFBBOdxKelhnZOtJD
         miIJA0DuGxbdcjhBDQS5VxUmekLNmvvL1fawxnkgkVW86EZT1F/7jz94KFY5pu4ZhxlR
         +Dyw1upBpS61/JF6MFRMmcySi966tp762DsxbzzFY1nO12eOZ5Mcoq9A/izdTRhBe+ny
         QJBgJzXSfybS+fdXQl9I/cT6QIWq0ar5rz5TByx8uX8ZeSmLNBBA5SnA/FB5tfnu4XWu
         zIjHyViLobzcG7Bq/vokmSebebbiE3cCYJsxoYFrLRE2UT2wROP13vWRGDjONsvOZLOL
         QH+Q==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nearthlab.com; s=google; t=1796121822; x=1796726622; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rAkvEZjvCtq5uxQHBuyfKB9giagLv8QDBYx/3sM4LmM=;
        b=IMxhzYsI1xT8F1TBrEamCcYaeQSAeao9IUj3PtQ7EGt2CJKUyhbJaNdkDODNmLF1iW
         SSbcR0imtAsd0eptJ7yM3Y6dbmGb8EBFGth/zrxxt7Irk/atlYX6mmIgJleYByaWdWQl
         N1GqcRRADjzGypjOhJbeR0pU1f4F/YFsSbKpo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796121822; x=1796726622;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rAkvEZjvCtq5uxQHBuyfKB9giagLv8QDBYx/3sM4LmM=;
        b=STzN7fz0IkkM9pjQmLPhwQi+K1B1MGCvpOfhAdRbXTGgtS3j03cpdut+sZMum/2iS8
         oFNTcjm4crPcusc6U6q/56ord2d5fO8Xip4ElDbv1u+5bBm0Kv2MFxV1PRJ+NIugLTgt
         HtDq5wMkzuSPBASes6dflUklzS0xz+a/tQH752csSGm7wB5ZRmPife4cx5aq64xNSQej
         WNUvNkhep8Y40LSfE0kUF91Tb6SjFTfFIcZKAU15AZHHbecjcgzt6rI2A1BEKGZXPnGz
         FMeTyZ7Ni0R5hCweOlTtG+rvEojYEhB39oho01Q573pdhhetzFXsxtUBE6vkDyp23WWe
         CkTw==
X-Forwarded-Encrypted: i=1; AL+hErHSefg5cPbniIzJmE0sVXzWlDaRMB4tQ1RDVSOMZOdApdJbh3SuRfko/GTo4RgJaWyyoIo8OH4OIq0neQGM29to@lists.infradead.org
X-Gm-Message-State: APuU4Z8Ckj32ZBhJb2dVkyflF8ClpRKOyyX0D7WGdnAVktWP8VwRWE8O
	ra6Toz7OMDRIbIrOzzuEttxKPKDc7n0+0d1Gv7ruVeBqTkp+aJX8TCc1ZRdJ0RCcDDXzhUmmZzZ
	BYGF6w3j1zeEqZFhE2NMWGc1DosMsGfvoERPSfVeLNQ==
X-Gm-Gg: AZFdTZfKQ9RDPCpxaT/vSSZbzShkbX7eZa4jOrOv7ueVVDBbDkm5U1gkVWJg1bXxUgP
	bKgNNWK3h243/8KNsNC4fQaHvEnQvoj93hgMbTXd/v2TsNFL5jlzd5Tzpv80J679h4CSFmkCxgf
	As2R2gRmoqpmEPnl3afUVQmJS2CZWStHcecTBKiWu4rUrO/OvWoI2ttKfTW/+4AAvUksMkf/e2k
	5IpsUuAAPW+HkliX4osg/OipwYJeO1O8nuKvGYc4LBmpFeKdHQ2+Nw1V8ySWrRXntlsC8CpSDj9
	BRqSjKspIrRXPvZlKYoXYBSmFZWGkUnYHs8l/d8/nwwQaXlZrX+v1J1tngyL1Y/FBMisPj24E8x
	X2/HHny7uXbGc1fwgN2b1r+x903XqVK5S6Rz/ig==
X-Received: by 2002:a17:90b:5904:b0:3b5:aa21:c5d2 with SMTP id
 98e67ed59e1d1-3b5aa21c63dmr221479a91.54.1796121822330; Tue, 01 Dec 2026
 02:43:42 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAFg7d9becn9_=ZzNwQ7bSBBNid28t_RnofL-Vb1cZVHVHxS9fw@mail.gmail.com>
 <20261013160612.GA1522005@bhelgaas> <CAFg7d9a2p2jtGyThS1M=2ZFDX0y5rpSK3H34ZuTz09R5r_ff0A@mail.gmail.com>
 <87h5i3xael.ffs@fw13> <87fqxbwla2.ffs@fw13> <CAFg7d9bXZEy78HqxyJ9J103FvRZLQ_jyDWUimDrHfEAQtNWDfw@mail.gmail.com>
 <87qzg2r6vg.ffs@fw13>
In-Reply-To: <87qzg2r6vg.ffs@fw13>
From: =?UTF-8?B?SGFuIC8g7ZWc7IOB7JqwU2FuZ3dvbw==?= <sangwoo.han@nearthlab.com>
Date: Tue, 1 Dec 2026 19:43:31 +0900
X-Gm-Features: Aa3M54rz4T--aH-FZDu1lW0m5cwn3Q4EhTMxhl_OfnIuZpZKIu_OryPZzuYDMcs
Message-ID: <CAFg7d9bGPzqJ94rAaWMG+ianvWiWyrDRkQyJP9O-TAMwKKqpBw@mail.gmail.com>
Subject: Re: [PATCH] PCI: brcmstb: Reserve only the MSI vectors that are
 handed out
To: Thomas Gleixner <tglx@kernel.org>
Cc: Bjorn Helgaas <helgaas@kernel.org>, jim2101024@gmail.com, florian.fainelli@broadcom.com, 
	lpieralisi@kernel.org, kwilczynski@kernel.org, mani@kernel.org, 
	bhelgaas@google.com, bcm-kernel-feedback-list@broadcom.com, robh@kernel.org, 
	linux-pci@vger.kernel.org, linux-rpi-kernel@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Inochi Amaoto <inochiama@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_024343_795643_F4EA1813 
X-CRM114-Status: GOOD (  27.46  )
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

On Mon, Nov 30 2026, Thomas Gleixner wrote:
> Gentle ping. November is almost over. :)

Hi Thomas,

Sorry for the delay. Some time freed up, so I looked into it a bit more.

The KASAN slab-out-of-bounds read still triggers with the Nov 8 patch.
The Nov 8 patch does not touch msi_alloc_desc(). That function still
copies only nvec entries into desc->affinity (mainline
kernel/irq/msi.c:87):

  desc->affinity =3D kmemdup_array(affinity, nvec,
sizeof(*desc->affinity), GFP_KERNEL);

With the Nov 8 patch applied, __msi_domain_alloc_irqs() computes
nvec_aligned and passes it to __irq_domain_alloc_irqs() together with
desc->affinity:

  unsigned int nvec_aligned =3D roundup_pow_of_two(desc->nvec_used);
  virq =3D __irq_domain_alloc_irqs(domain, -1, nvec_aligned,

The affinity array built by irq_create_affinity_masks() now has
roundup_pow_of_two(nvec) entries, but desc->affinity holds only nvec
entries, and the allocation reads nvec_aligned entries from that copy.

A fix against mainline msi_alloc_desc() (the Nov 8 patch does not touch
this function, so it applies on top):

--- a/kernel/irq/msi.c
+++ b/kernel/irq/msi.c
@@ -66,10 +66,7 @@ static int msi_domain_prepare_irqs(struc
  * msi_alloc_desc - Allocate an initialized msi_desc
  * @dev: Pointer to the device for which this is allocated
  * @nvec: The number of vectors used in this entry
- * @affinity: Optional pointer to an affinity mask array size of @nvec
- *
- * If @affinity is not %NULL then an affinity array[@nvec] is allocated
- * and the affinity masks and flags from @affinity are copied.
+ * @affinity: Optional pointer to an affinity mask array
  *
  * Return: pointer to allocated &msi_desc on success or %NULL on failure
  */
@@ -84,7 +81,8 @@ static struct msi_desc *msi_alloc_desc(s
  desc->dev =3D dev;
  desc->nvec_used =3D nvec;
  if (affinity) {
- desc->affinity =3D kmemdup_array(affinity, nvec,
sizeof(*desc->affinity), GFP_KERNEL);
+ desc->affinity =3D kmemdup_array(affinity, roundup_pow_of_two(nvec),
+       sizeof(*desc->affinity), GFP_KERNEL);
  if (!desc->affinity) {
  kfree(desc);
  return NULL;

This makes desc->affinity hold roundup_pow_of_two(nvec) entries,
matching what irq_create_affinity_masks() allocates for PCI/MSI with
the Nov 8 patch. It reads roundup_pow_of_two(nvec) entries from the
caller's array, so it relies on the caller passing an array of that
size - which the Nov 8 patch does for PCI/MSI.

I also looked for places where rounding Multi-MSI allocations up could
cause a regression.

With the Nov 8 patch, the MSI core asks the parent domain for the
rounded-up count rather than the requested count. GICv2m reserves
exactly the count it is asked for, so a Multi-MSI device whose vector
count is not a power of two occupies more SPIs than before - 8 instead
of 5 for a device that requests 5. I don't know whether this will turn
into a real issue.

The patch also runs the per-interrupt setup loop over the rounded-up
count, so the interrupts the rounding adds - the ones the driver did not
request - are activated at allocation time alongside the requested ones.
For a device that requests 5 vectors, 8 interrupts are activated instead
of 5. I don't know whether this can become an issue with any real
hardware combination.

Another way to pad the affinity array: instead of adding a totvecs
argument to irq_create_affinity_masks() and updating all its callers,
let msi_alloc_desc() handle the padding itself - allocate
roundup_pow_of_two(nvec) entries, copy the nvec entries from the
caller, and fill the remainder with the default affinity.
irq_create_affinity_masks() keeps its current signature, and
drivers/base/platform.c, drivers/pci/msi/api.c, drivers/pci/msi/msi.c,
include/linux/interrupt.h and kernel/irq/affinity.c stay as in
mainline.

This does not change the two side effects described above.

Sketch against mainline kernel/irq/msi.c, intended on top of the Nov 8
patch with its totvecs changes dropped:

--- a/kernel/irq/msi.c
+++ b/kernel/irq/msi.c
@@ -68,9 +68,6 @@ static int msi_domain_prepare_irqs(struc
  * @nvec: The number of vectors used in this entry
  * @affinity: Optional pointer to an affinity mask array size of @nvec
  *
- * If @affinity is not %NULL then an affinity array[@nvec] is allocated
- * and the affinity masks and flags from @affinity are copied.
- *
  * Return: pointer to allocated &msi_desc on success or %NULL on failure
  */
 static struct msi_desc *msi_alloc_desc(struct device *dev, int nvec,
@@ -84,11 +81,21 @@ static struct msi_desc *msi_alloc_desc(s
  desc->dev =3D dev;
  desc->nvec_used =3D nvec;
  if (affinity) {
- desc->affinity =3D kmemdup_array(affinity, nvec,
sizeof(*desc->affinity), GFP_KERNEL);
+ unsigned int i, nvec_alloc =3D roundup_pow_of_two(nvec);
+
+ desc->affinity =3D kcalloc(nvec_alloc, sizeof(*desc->affinity), GFP_KERNE=
L);
  if (!desc->affinity) {
  kfree(desc);
  return NULL;
  }
+ memcpy(desc->affinity, affinity, nvec * sizeof(*desc->affinity));
+ for (i =3D nvec; i < nvec_alloc; i++) {
+#ifdef CONFIG_SMP
+ cpumask_copy(&desc->affinity[i].mask, irq_default_affinity);
+#else
+ cpumask_copy(&desc->affinity[i].mask, cpu_possible_mask);
+#endif
+ }
  }
  return desc;
 }

The #ifdef CONFIG_SMP block in the fill loop above would be better
replaced with a helper or the like.

Thanks,
Sangwoo

2026=EB=85=84 11=EC=9B=94 30=EC=9D=BC (=EC=9B=94) =EC=98=A4=ED=9B=84 6:44, =
Thomas Gleixner <tglx@kernel.org>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1:
>
> On Tue, Nov 17 2026 at 11:39, Han wrote:
> > Hi Thomas,
> >
> > Thank you for the updated patch.
> >
> > I will test it on the BCM2712 with the same setup as before and report
> > back within November.
>
> Gentle ping. November is almost over. :)

