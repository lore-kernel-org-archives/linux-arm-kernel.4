Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26FCB606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 23:14:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UAuFSG8P;
	dkim=pass (2048-bit key) header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=CZzyWEAe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wfgyGuVQpHXcE47L95b8LHmUgJ/zewdwiF+HexXSNDY=; b=UAuFSG8Pw7Ygll
	yHq8AxMcS7fBAyIa3Sb1VQnn+QQ9UPpdS0KNLm4G/Oe1KHu//jMIobsRTcPNrFc660eX/udqfGnqw
	iigCtsDickQTDyffsodOr/4QoufE4WQkkqY+LrNI/PhyKtSjA/T5DVobGnMHVVcOExtsABUE4AG6M
	fO4bIOfhUW2Kqu6f7ZYHI+ppA4OqFrWOiiUQzRwmIdzWakO8tPsT1+WtsnVPefc/dHR/qDH8buyas
	I1i8Tb2uMfPh2x88/olxsXzQE2QN+Dt+zEeFad6jfdwHhaa9/84Q+nLt12VpWdAdfaRlU8uiWIwi9
	qWlObHKrRQOFo0JbWtmQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZcTf-00000001jhn-38jA;
	Fri, 04 Dec 2026 23:14:07 +0000
Received: from mail-pf1-x42c.google.com ([2607:f8b0:4864:20::42c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZcTc-00000001jhQ-1go5
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 23:14:06 +0000
Received: by mail-pf1-x42c.google.com with SMTP id d2e1a72fcca58-8b2382bf051so828277b3a.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 15:14:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington-com.20260707.gappssmtp.com; s=20260707; t=1796426041; x=1797030841; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wfgyGuVQpHXcE47L95b8LHmUgJ/zewdwiF+HexXSNDY=;
        b=CZzyWEAeTn5BX4sn4pcggLIh4T1VdVuLeF1+QDyyWYfYAAKeXR+GUBZnKdaEIQ0COG
         nKmeEPb47ZgkenRVzOE7mPEWHAcdxrTWSP5tvCISIYZRe3Q8HE+xR9847GGq1s8i7qSW
         P246bv9P+k3XIN0hhauIgMzbY0XthRMzW4GfYuVUPXJrLNHE+Mh0pXb36j6EW6Sannqk
         xbOoeVv8e7tHYkOmelsSFuejhBS8Qlx6SZ9WnXPj09VR9/pnd3TFDpsoX7pgWrG3cYRs
         ikDG8aAL1oEUdTO+VOgkH+G3tQ/Y/YJM3Jmpdse0mxhf9mg2TQjH0T+4tgqTQbqpyzo7
         04FA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796426041; x=1797030841;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wfgyGuVQpHXcE47L95b8LHmUgJ/zewdwiF+HexXSNDY=;
        b=VrscSDfqYwzGWLFARGKhS/TELA7VPmq34/cxytOeBjOUHKdz9Bfsxcen7mTuYsV71V
         WG/z2WHWU+WlHSqwOBzwDRAI/SF0kKJ4C/20KMU65mxGMbvbisycURzLlk2lv9icwKWS
         d7Ci0aXtjZqLLRj2VK69mJ0G9FQGOZe0h5OpNQz/n8nak9RIy1qwArvt7AU2WO1Hnv5g
         5gg3my1Rs6YhDDawSpWhOE6VTQOaMxeETB9FCU7hWn/1LyyMcXsv+WvZNNUT/kBDRH9d
         mB0LOinyi6h2U2uksA7f9AvdDSmgrHHWD1d4rQ9sizRyBjmJ0bLsab9oRIRuEW+WKc/G
         4gMA==
X-Forwarded-Encrypted: i=1; AL+hErEz6N7u7nzGv+vZ7jFwNDBAwV4SvXcpzV1FxLuJOtooZll8vpdJZWJufuK2e9ISwCFma18ORz7RfGHDrS8l0BUw@lists.infradead.org
X-Gm-Message-State: AB4q+uHtWd+hup1dEzLm3SJToeAefdz6iPdhXv2lyDRcMPhe0pawIeps
	HFIOPmGLIbRx+a1mcVcV0pPjB2EuZEPe8ONpN6rjr9r5MpOW/m203gl61758IXTM3IQ=
X-Gm-Gg: AZFdTZd5oqxf8p+3zvsga7YfRUeddtFCv7jm3bqwXeoMtcxpNW5/dmMqdxdhoTJ1N1s
	DYjHrK5osHGlemeiUGDezfzfaGaBZGi5cDJdt6pu/lLDgdc+zLP2fPS32cBEmZPwHWP/EcEn2Ah
	wA3+Fl8FvMwcERqugja1VzwsoFONF0cz55VNUeK49qQUAbe6epoIS/eKDIc5W8Uz45S5nf6eOvH
	orsBgJz9S210GiO/41UOpzQ6n43eUGMngT5aTiP557yuX2GjlhCb90JMAafBFFut+QtZRkvvu+T
	ogiwIgemCA0De6tXXcqoE3ufbO8sdEGHdoihIhXqk79aVjc7/wI2EAVjaDyRueFCxInTmkGlunF
	IsGwctI700EuLf/sN2iTWXMVScr35nU2KxpQ0Gf6gUEMR1CjGO05mSE3CWSow+A2hhYo6NW4ShD
	xnlLRSKOcW3M1g+tMTos84REWXrerzuIidWlWcQAihue6zirjnAXJHa7XhD66QEKajm33K5q4DO
	4n1J768cg1iuXJz0dP3c74Rnr5UqCC7daZ/v8nGvfcO8kHmCE/Rlg8w3YOpdKlhbH/O0QH3oMYT
	gCoV7aY/bwt5Hy60AZ7/Xguy7sLNIIYUrcHTrJC5wEntT0bzc6s2IDnp+KDqi/DC24F4y8L98Vi
	OfFbDUZVnAden+A==
X-Received: by 2002:a17:90b:5488:b0:3b1:64d3:f308 with SMTP id 98e67ed59e1d1-3b5e0626213mr3313446a91.43.1796426041271;
        Fri, 04 Dec 2026 15:14:01 -0800 (PST)
Received: from wak.c.googlers.com.com (246.21.127.34.bc.googleusercontent.com. [34.127.21.246])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc35aecsm5872158a91.9.2026.12.04.15.14.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 15:14:00 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Tomer Maimon <tmaimon77@gmail.com>
Cc: Andrew Jeffery <andrew@codeconstruct.com.au>,
	Avi Fishman <avifishman70@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	openbmc@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] ARM: npcm: Add CPU hotplug callbacks for kexec support
Date: Fri,  4 Dec 2026 23:13:58 +0000
Message-ID: <20261204231358.3790643-1-william@wkennington.com>
In-Reply-To: <CAP6Zq1hd+6c+Nvn6jO25G+oarp=b0PFApcJi+fT3iLzWUVTiUg@mail.gmail.com>
References: <20261128095254.358131-1-william@wkennington.com> <CAP6Zq1hd+6c+Nvn6jO25G+oarp=b0PFApcJi+fT3iLzWUVTiUg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_151404_592207_59E9C03D 
X-CRM114-Status: GOOD (  17.09  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 08:17:31PM +0200, Tomer Maimon wrote:
> Hi William,
>
> Sorry for the late reply, and thanks for updating the patch.
> What workflow are you looking to enable with kexec on NPCM7xx? It
> would help to understand where a normal reboot isn't sufficient.

The primary use case is kdump. Even for crash dumps, kexec -p goes
through machine_kexec_prepare(), which fails with -EINVAL on SMP ARM
platforms that do not implement CPU hotplug callbacks. A normal reboot
loses the crashed kernel's memory state instead of letting a crash
kernel boot and save a vmcore.

We don't need regular kexec over a normal reboot in production; kdump is
the real motivation. Rather than resending the old v2 WFI stub (which
leaves CPU1 stuck in kernel text and breaks CPU hotplug and full kexec),
it turned out to be straightforward to hand CPU1 back to the boot ROM
and make full kexec and CPU hotplug work properly.

> Have you tested repeated CPU1 offline/online cycles and a kexec into a
> second kernel that successfully brings CPU1 online?

Yes, I tested this v3 patch on an NPCM730 board running Linux 7.3.6:

- CPU1 offline/online: 20 cycles before kexec and 50 cycles after kexec,
  with 0 failures. On each offline, SCRPAD transitioned to the boot ROM
  parking address (0xffff0218) and CPU1 came back online cleanly. (An
  earlier revision of the ROM-parking path also passed 200 cycles under
  load.)
- SMP kexec: loaded the same 7.3.6 kernel with live /sys/firmware/fdt
  and initrd via kexec -l and ran kexec -e. The second kernel booted
  cleanly with both CPUs online ("smp: Brought up 1 node, 2 CPUs") and
  then passed the 50 post-kexec CPU1 hotplug cycles.
- kdump: loaded a crash kernel with kexec -p, triggered a panic via
  sysrq, and captured a vmcore cleanly.

Thanks,
William

