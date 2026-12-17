Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 774BD606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 18:06:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zmLC4dJl;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MZI9rLiX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=c7zm67f3jUz24/roys+4WpcD9JHD1m2XEz8oLRMbaTk=; b=zmLC4dJl+sfjhR
	c6RF4XGU7wnxvPaJd0BDDfH1+TF8BW28Fnlfh4IvyreilwSVt5r1CxhIsfC79L7FlSF8PV5cYeUKQ
	Bcr/pk3kDpl9XyQc61WR2FnyMWPhA/gmjvK5yc/Ge7mzoJimdTE9ASo+k03Ys4PeQTQgGxECZpIkB
	7IRP/Fkxm/7WFdt3nDrKMWmlQC+LWwwfMgPu5HFHTbiiHDVpOm/oOm+hEYQxyeb72EYpGPDRwEeMt
	HIReUC1S8kVaHSEroMmTsngIIZtU06FEcEfJxvJfVg1ErLmjB6+vTkucB6vZmCnxZZrRht6nBAcWg
	1G4y/K0u3m97MjmpJsHQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeFre-000000001sI-1wQm;
	Thu, 17 Dec 2026 18:06:02 +0000
Received: from mail-qt1-x834.google.com ([2607:f8b0:4864:20::834])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeFra-000000001qt-2VkJ
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 18:06:00 +0000
Received: by mail-qt1-x834.google.com with SMTP id d75a77b69052e-560369c1dbbso3181cf.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 10:05:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797530757; cv=none;
        d=google.com; s=arc-20260327;
        b=sOgUH+xFPTiEEseCgDviN0TKVNIAdPyLARp2Jk8XT560iswoy6Y0CoFAubpgBP2lOS
         mYNoM8Y9jkKh+jimW/++Nv1pf9XGgXGLgBD+46sptK3HqW1EIs7OGkbpmpKA4jxNhgIo
         PURlN1zfht1ayQZs39/U8KBAZREheyDdDqGiGGY02pgAzbgnfJQ/DV5x87CYIxwOZtmm
         lFWBO1ebVD1QGT7mIlueRLpwVDEbxLWKC4OiGVF83OrgA/1hjzGC+en+6UURA0EDh3Ia
         3CNP3+8vj9Gn15UjGfonkHRG69746rGIC9i1YavhM6t7FXj5rNEzdeW4qzct0am1S8B8
         aUVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=c7zm67f3jUz24/roys+4WpcD9JHD1m2XEz8oLRMbaTk=;
        fh=uHK9u8ebqXr/HD0sZ8VEnCUoQK1kr453PYJVNm2GzEY=;
        b=qoFTOpYQKIdvKFChgUXCgEqZ+TEOvUiXMGen+FOG65B1YJBwPrIUcWxEyt4GKtYLXi
         qTT/k8FLiavE+TGbgMYHGx8SLS/EAaJVwS8R/lZRi/+CFq/1wCPqTx6hPWEz46hTtBnn
         wr4vsMhi5qMBEE6OLDrpG1wN7oVRvYdho6+mjI/D63Vn1X4srQ9ALXSult44w5ntbmmY
         HlpJWjZQ89PJNxQaeiQFOaPr7tlLSpur3WwHfRcX6j7QSHq+ljCT1IcyJFNYtczRAr9X
         eA29tyEzk9rWRAoZSEapEuUGU1rZpYOjqTe5PaIGKvGlGJ0NmxT4cs4XxA1vexsta2/p
         fDgQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797530757; x=1798135557; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=c7zm67f3jUz24/roys+4WpcD9JHD1m2XEz8oLRMbaTk=;
        b=MZI9rLiXOoqHCUcZ3exHBLwFyHwTA1M7IJrJdqqtxOrRnd0AzU+6wm+eDgsBOXzKUO
         pCQfJjeUM+iClVZLLk3yhywxs1LkBbp09vU3LgpbEXDeXJIYfYD4OrfxpJggQ9qB5t06
         UHdYWvRsQqVeFpCbVETZqyBQra8TMR8an/CU04UXdTLkNyjh8uvdvAXUYlir+w5IQJf3
         9LgnRYk5xZYXfJ0baaD98cwGXCxsXbFDzr2csdaYTDeEGaOEQ7X/Af16Gj/Oe1v99QZc
         LUmrcKW7bGOCauUhOIwL2EOp89p0ak7jAFnrANQuhWa8XtsU99z5XerbVSTmMuReC9SH
         ib8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530757; x=1798135557;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c7zm67f3jUz24/roys+4WpcD9JHD1m2XEz8oLRMbaTk=;
        b=xkrmou9QPe73kd1VGFJzaEXT+ebohC63+W/oDQquJiusEIs68cG9P458A9CXr08VkX
         kvlM5FWt5dpOZ20p4pCjr3pY8caUTlSqjj9LxhIXK4F3YPKdRR1qNU/hXFpMWE3EIVgg
         3BqNnHY2awWNR0Y+zTBjohuyfT4DpAk8SCcCrvkjZQFuX1sHHUZ5dlQSet7hlp/YwhnK
         YrGq+zaxdsAIVMRBXEdQTaUkKdls+yyiDJIr0xTtmgbp4ZEfQK9RE12d/7jMzRPWBuOP
         G1AbVhf+vF4qv/7gyC1zTP6jxGcBP/eLg7yP43Y4RW3U8cyTHk61aqRBel0kh/xUzqeW
         fUEA==
X-Forwarded-Encrypted: i=1; AL+hErGZGBocgjyQQzeXdz+dRKnnBn+iVe300LYoPJK3DTQTgGhAkjrYh5SVmjxQH7yl9qCxHl/+gttjwvqd/SgO0B3r@lists.infradead.org
X-Gm-Message-State: AB4q+uE7nIiRdgTxkwiZgjQIGwA3SrlFBlwshgKS36vJRWPEMRLhG26a
	Ij1hKN0oPx85zAbx5Hng+OvrKPhHaPxDBLqnVRgMR+LK7MZkL+Ucs2Ue45rLg040CruCHrpOmkN
	hcY1latpwkwAdxLYql2t0pV8wM9h64Nq4l9DF1C6V
X-Gm-Gg: AZFdTZezzNmXd29S6qh6GAqLxEX8eVL8EmSnGAGIH95OYV/aXATTYZGjl59hy6kFFb6
	YQNK5UpZLDB17O1zZAuvot3rpJzYLAnjWk6m7ql//xYoacM5bP1PM9suyPIwQzxr/yBGBVhkGRT
	5SlEWXusk24cRdYxFfbSGnpE3yU6+UqBwksVSwDmnS8wYhYK0yxJq+uQJaoFM5e1w/B86OZBvH9
	FD11EepjXIZuUncFTfT3LIDEwGCT0E4IwitiyXguuqZ3UQlkfQTk5WDZDEoME1ekUAwrQb78K/C
	2rhvahivoVvXlKPo2RtF5gmX7TVTFh7a6SxmilUI09YPhzH8R2iAcVlkz8KDLwLxXnaN2j05y+7
	ERF4C1E2NWL1CB2K0/f6zArAkNJv7bv5MhfEn07ZoJB4sSYgoCrdDJdgupRqSvda8XOTFuPWLee
	bWUuMkznhIRX4K
X-Received: by 2002:a05:622b:3cb:10b0:531:282:6560 with SMTP id
 d75a77b69052e-5605aa5c4f6mr1627751cf.15.1797530756333; Thu, 17 Dec 2026
 10:05:56 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217054630.1711222-1-irogers@google.com> <20261217055133.GEayN4ZdkTCAC1MWe_@fat_crate.local>
 <CAP-5=fUxp5agPgMuumbrLWMpNMTJ=0ZTpnMgUjajGhr_rXQiBg@mail.gmail.com>
 <ayOpryzAxxqZVnWa@J2N7QTR9R3.cambridge.arm.com> <20261217085607.24ae69f8@gandalf.local.home>
 <20261217105937.13df4392@gandalf.local.home>
In-Reply-To: <20261217105937.13df4392@gandalf.local.home>
From: Ian Rogers <irogers@google.com>
Date: Thu, 17 Dec 2026 10:05:44 -0800
X-Gm-Features: Aa3M54oF9UaPOV2K_ILjc_RhiGFdV9-zZLFpET_u2QDRhJ883n39BTmCWUeo7Ew
Message-ID: <CAP-5=fUD1XVa8s2i5pBSm+n1cjV5cLormcvBYUnUxvazK6PxFw@mail.gmail.com>
Subject: Re: [RFC PATCH v6 00/15] unwind_user: Minimal DWARF CFI user-space unwinding
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Mark Rutland <mark.rutland@arm.com>, Borislav Petkov <bp@alien8.de>, linux-kernel@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, jremus@linux.ibm.com, jpoimboe@kernel.org, 
	peterz@infradead.org, mingo@redhat.com, tglx@kernel.org, 
	dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com, 
	catalin.marinas@arm.com, will@kernel.org, 
	linux-arm-kernel@lists.infradead.org, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, linux-riscv@lists.infradead.org, 
	hca@linux.ibm.com, gor@linux.ibm.com, agordeev@linux.ibm.com, 
	borntraeger@linux.ibm.com, svens@linux.ibm.com, linux-s390@vger.kernel.org, 
	luis.augenstein@tngtech.com, maximilian.huber@tngtech.com, 
	gregkh@linuxfoundation.org, arnd@arndb.de, linux-arch@vger.kernel.org, 
	shuah@kernel.org, linux-kselftest@vger.kernel.org, acme@kernel.org, 
	namhyung@kernel.org, linux-perf-users@vger.kernel.org, wnliu@google.com, 
	dylanbhatch@google.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_100558_638372_9A1C9147 
X-CRM114-Status: GOOD (  16.91  )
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 7:59=E2=80=AFAM Steven Rostedt <rostedt@goodmis.org=
> wrote:
>
> On Thu, 17 Dec 2026 08:56:07 -0500
> Steven Rostedt <rostedt@goodmis.org> wrote:
>
> > Ian,
> >
> > If you do have changes before Christmas, I'd like you to send another
> > revision. But perhaps trim the Cc list.
>
> If you want, just send them to LKML and linux-trace-kernel@vger.kernel.or=
g
> and leave off everyone else to not bother them. That way they will still =
get
> reviewed by sashiko and I'll have easy access to them via patchwork.
>
> I'm surprised that the x86 mailing list doesn't have a patchwork componen=
t.
> Well, I'm not really surprised, as I know the x86 maintainers hate web
> interfaces ;-)
>
> But what is really nice about patchwork, is that it only displays the las=
t
> version, so if someone does send 10 versions in one day, only the last on=
e
> is displayed. Hence, I'm more immune to the multi-sends than others are. =
:-)

Ack. I will drop everything other than linux-trace-kernel@ and
linux-perf-users@. Often times it is hard to know which exact list
someone is subscribed to when they complain about volume. I'm not
trying to flood anyone's inbox and care more about the content of the
patches than their delivery mechanism.

Thanks,
Ian

> -- Steve

