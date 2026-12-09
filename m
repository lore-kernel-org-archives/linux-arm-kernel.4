Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC82D606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 11:57:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=j2bCjVQY;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=P+UgCFGF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vIF2lwIwghGbzuFX5TUgN70pXuev5Fg4j74Z3iBccKM=; b=j2bCjVQYclkvoQ
	O9yTwHg+JrpZau31Ui0ngmOPpM7u8JDIE9qSGwImwYeefG8f1LWv08CIDp+tY3Cei65zNGDlqk2av
	OwKvbzCdyrx/FGUql+ayIaIwcaE3RSWXGHJrxNPuHNN+3uyDEsEHait+48Jgp6gMWiln86n2kdXsq
	nuiKJ6yQa0lrlw9TLJn/BCIfjNYknX5dN5Qr3OuKe+QPrysRikBdbiJ/kS6KTqULyqJpbUE0zBMjE
	O9T4u2q1tiH6IOge7kLkxQ5zJ6HZYqz9sTw9ICoHJK0DGzLbg342b1/KYlPI1G5JsV5dsw1n1C3gw
	RBaEF3zxf/FWjSmaCguA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGIW-0000000BvZ5-3tgm;
	Wed, 09 Dec 2026 11:57:25 +0000
Received: from mail-oo1-xc2b.google.com ([2607:f8b0:4864:20::c2b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGIS-0000000BvYC-1sz2
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 11:57:23 +0000
Received: by mail-oo1-xc2b.google.com with SMTP id 006d021491bc7-71bb0f27587so541267eaf.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 03:57:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796817439; cv=none;
        d=google.com; s=arc-20260327;
        b=hPQmeAPq6TrV3b+r1fSqopOmTR6BiCxqyvnXL9de5vl4PX9vepipRb+85UMrc4k60+
         HiBF1rbGTB0voYrvuoggB/sDRGcvhrlO+tWzaeWZn9bdmIgBa+CeTH/hBMvmjiD5E8Ye
         3rvx5CCYtFk2fzZmZwr5EOgq0Vauw00XpdX1P7JTkfIfuP4YrSmqldk1xTHCPdUJuhUw
         5faoN0Oc6vPf3YZKxAmDpUwMuBsmtKD0X3hnNSxYYuGWCYJ2fdlN2MgpQcVOltT8MHii
         GNlNfWS9d+X2g1UyGo3WM/y8Gpkg+lf8y7jXWn3nJ9Vjjte7fnXP5eNgmGP1m1BtA4wP
         gu1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vIF2lwIwghGbzuFX5TUgN70pXuev5Fg4j74Z3iBccKM=;
        fh=mY1Z3KECb6IbiSdkZD88AORlBTeZqDMKyjUIXEKXN5M=;
        b=WOdWXfcmJkkJggWxFrXSuEk0qxUZBPpArTDQXJ0kx4FwTKVKlaBSZKIHFQAwtXt9dr
         886jRKSEy1ZEY1jkbZ+/gC+9R4YcdPFzZ5MVunpF4Mb8Jm56mPa9f5y+XOieIzg5b6ha
         yH1XwFFVRXQhuGzO1HdsZK9GsCv8AgYNnfqtvQASNYMK9longJGnV6Sf4297xzCz6wB0
         nxN2wdfJoS9U5mJXABuJ5i4XTlzN92VI/0dJ4GojDNGv9jdcy82Pi6rJr9AUfcDll8UH
         L8rRNnV2TQ6GxQRGA+DieI7RaAI4UgIYFUtOg9zf2bCsyNrQFXTy+Hzhd6Ce5XEbx1bt
         PiuA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796817439; x=1797422239; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vIF2lwIwghGbzuFX5TUgN70pXuev5Fg4j74Z3iBccKM=;
        b=P+UgCFGFDsDs4arFC4oe0/10iDyOwimuodblUrQgrRglhFm/cCHWedt7uz0YuCFtHY
         5oKncxY/8ep/uGQkslKwYZlcAtOSK0lAJa/RpnvvsS6mgYlDg6j/5ZFr+zUHGjv83xC9
         CgpP9CfTdfmmjBTh18x/f6GNC46txHDQAdG72YaxJ6LHBUrHAkUrMQ0nHB8motB7Kpem
         I7vaM7805oc17xQbiXMjX8BLySw2BfX3f38VVghvdw/aPtBs40LQHG6ttzj98MouSzqb
         UZgpY12ZdqzjLoeMvCU+iMXqa63XC8k0qixH4umdQvUoYBt78jvVOkB+0A/+duO5KYdc
         uvCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796817439; x=1797422239;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vIF2lwIwghGbzuFX5TUgN70pXuev5Fg4j74Z3iBccKM=;
        b=Td05yV/z4hrVdEv5zO5EVQ4YPd927/83wgOdU73PsXcCKTMimhdgbnhrqmjA0UNCyD
         i3+JMnDtSFlpQ6/9a3VFAU9ql1NzpPOzLSZvAuJj4tBd91fBbrXbf9Rt8hds14xc/wfb
         GWOnJC759X43MOP5uTeBltaYOyPj4yjBTiJhYmnIxRlAtMjgir6N/2L1/l2IaSIiHeeO
         tQJWaXzBoO06xdjJyUpXSjq7yPrmkTscMKSgtLoNNwcOcHgrdC35h8zNefrKN4wXgd3M
         SNzkw/JE81VEOwV2mTp1yRf59Egt4+rr+hx4+y7VCM+KNRHnm7/ZPZaATXONu21NC8vm
         ZZsA==
X-Forwarded-Encrypted: i=1; AL+hErESCnsQAXueH1vEoTLJmDaUhGktLofqNQqmzxNf2KfngnWHzOB8jhIqxeOZUxBPaHctKGLidwfFFVzcENyGLfF2@lists.infradead.org
X-Gm-Message-State: APuU4Z/JnybthOmdMpYwOP1aMBMHl0/hYhHP83RZBFCae+PPBPHenC+N
	gOBeGtznWmtAJZgkOHO8GGeRau0wlpgKbPMwOSAUymOcjwIafmoztwhYjPFA4wSLwJzk23uMtto
	eigIvIbxFRQ9n0ydlJ5EiDJw6SdSnLMgbU/GnhZLWog==
X-Gm-Gg: AZFdTZfzwvY7CGpiZInV7o+ThF3w2U2Sjn12iM+8SDOsdP/smgNOQfBrKNl0FnouMXN
	MYbOu9epDKWkF6U/UJsIZwBDjEe/Bbjm7SAcnbr1qCmdYGz0fjUGMPIG1kkSgUSl7IVzPZplJMK
	nY+kB6PYWJsns6YUTirIN55OBQyBltf6+cCl5+QRcAvnT3ro2qVsQaiC6ZkDVXQ4gC4kIJxYl14
	JXL7Qa4RSoHdPJrsLPCUCZ1FMFoF+qx0MoN/o42849LKuwHmIzcsE3YR9nhiDvTRrxSXMU2feG5
	azpM643xo9667/v3dazWGE4SPcp2mAld33RhSYzMS+53cxFB+RypexPiKg/QrXJCmISf435Tdm/
	D21jUKAu3X+wX9h5mKsDcyA2ZG69YrFUxQoCVNTMek7q6jsKf5jZ6YE5GhBHQ
X-Received: by 2002:a05:6820:61e:b0:71a:f900:5348 with SMTP id
 006d021491bc7-71c299e08c8mr1724891eaf.32.1796817439250; Wed, 09 Dec 2026
 03:57:19 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260807-counter_delegation-v9-0-58658104e487@meta.com>
 <20260807-counter_delegation-v9-14-58658104e487@meta.com> <af832d45-c73f-8ccc-45a5-d9e2633ef7da@kernel.org>
In-Reply-To: <af832d45-c73f-8ccc-45a5-d9e2633ef7da@kernel.org>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Wed, 9 Dec 2026 19:57:07 +0800
X-Gm-Features: Aa3M54ql2QF5YK8pEuQSQgGpE-MHkRCmDJbsMaX-RCltfi2gVtSn3wbr5PFkGMs
Message-ID: <CAEEQ3wm7LxfJMXkeGfuLc5u1Ni5a__2wOUV4kJZxCAJ2JGCxHA@mail.gmail.com>
Subject: Re: [External] Re: [PATCH v9 14/20] RISC-V: perf: Implement
 supervisor counter delegation support
To: Paul Walmsley <pjw@kernel.org>
Cc: Atish Patra <atish.patra@linux.dev>, Will Deacon <will@kernel.org>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Anup Patel <anup@brainfault.org>, Ian Rogers <irogers@google.com>, 
	Rob Herring <robh@kernel.org>, Mark Rutland <mark.rutland@arm.com>, Jiri Olsa <jolsa@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, James Clark <james.clark@linaro.org>, 
	Namhyung Kim <namhyung@kernel.org>, linux-riscv@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, Conor Dooley <conor@kernel.org>, 
	linux-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_035722_231772_515D8FE4 
X-CRM114-Status: GOOD (  27.25  )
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

Hi Paul,

On Wed, Dec 9, 2026 at 4:19=E2=80=AFPM Paul Walmsley <pjw@kernel.org> wrote=
:
>
> On Fri, 7 Aug 2026, Atish Patra wrote:
>
> > From: Atish Patra <atishp@rivosinc.com>
> >
> > There are few new RISC-V ISA exensions (ssccfg, sscsrind, smcntrpmf) wh=
ich
> > allows the hpmcounter/hpmevents to be programmed directly from S-mode. =
The
> > implementation detects the ISA extension at runtime and uses them if
> > available instead of SBI PMU extension. SBI PMU extension will still be
> > used for firmware counters if the user requests it.
> >
> > The current linux driver relies on event encoding defined by SBI PMU
> > specification for standard perf events. However, there are no standard
> > event encoding available in the ISA. In the future, we may want to
> > decouple the counter delegation and SBI PMU completely. In that case,
> > counter delegation supported platforms must rely on the event encoding
> > defined in the perf json file or in the pmu driver.
> >
> > For firmware events, it will continue to use the SBI PMU encoding as
> > one can not support firmware event without SBI PMU.
> >
> > Signed-off-by: Atish Patra <atishp@rivosinc.com>
> > Reviewed-by: Charlie Jenkins <thecharlesjenkins@gmail.com>
> > Tested-by: Charlie Jenkins <thecharlesjenkins@gmail.com>
>
> Thanks, queued for v7.5.  As with some of the previous patches, I had to
> make some changes in order to apply it, so I'd appreciate it if you could
> take a look at what was applied.

In the applied d03059d268, cinfo is a local union that is never
initialized, yet cinfo.type is read directly:

union sbi_pmu_ctr_info cinfo;
...
if (ret.error)
        continue;

if (cinfo.type =3D=3D SBI_PMU_CTR_TYPE_FW) {

The v9 patch had "cinfo.value =3D ret.value;" before the type check; it
was dropped when the masks were switched to DECLARE_BITMAP. The
surrounding code still reads cinfo, so the applied version uses an
uninitialized local.

Thanks,
Yunhui

>
>
> - Paul
>

