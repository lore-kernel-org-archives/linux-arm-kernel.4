Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EB6C606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 12:58:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MEF4wYmn;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KOfgGGCV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:Message-ID:Date:References:In-Reply-To
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SoqLU+wHX6dWxvky/Elq0uVQvQW47qSQMbgTf66ZVVk=; b=MEF4wYmnm/Cf5eNx/Z3vOCXnik
	1+iDSPmBaIpeXmqcV+j+ly70qZjaqbdDzvmp+2KnCCUkM1EYuK076jcijO7Ng84VRhGhYaAh5eE8A
	TUXkUrVLahRBeiYLHYWsSWwhUUI3ou7xJerLQv84jcZapI1B4QrkqjePg4lzo7vrkAU87DruaT8aK
	4+sgCSBIK8aJfzEgxQJgj8qvPoXLncTJjLfc4DjL1NybU0Fl6R0SsQgm9D6aJ3mfdKSMN0+iU0Lfd
	hEq/p7Nk7SZn50d5iGWaGC4c3B1WwuIPw2WTjdsK+R2uXjGb8tuiwDb8A6Zf8gDXJhJmE6IeBlfTu
	Qtw/8Wiw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc0Ct-00000000kli-2UCn;
	Fri, 11 Dec 2026 12:58:39 +0000
Received: from mail-pl1-x62d.google.com ([2607:f8b0:4864:20::62d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc0Cs-00000000klJ-0nUv
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 12:58:39 +0000
Received: by mail-pl1-x62d.google.com with SMTP id d9443c01a7336-2f04fab527eso9153335ad.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 04:58:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796993917; x=1797598717; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SoqLU+wHX6dWxvky/Elq0uVQvQW47qSQMbgTf66ZVVk=;
        b=KOfgGGCVT6JTKw1OelhyIcn9Snvg5aMylnqgLc3fPNzoZqRvtl6r4UUA2hy3b3O7Dg
         P0K7ESZsHBgahQDInnZfcxD5sFGZA6aSaqGxeti6Zv1cgGsppKrjnZsTHcMdSWs8Xr/Q
         iT7DWdn6YKrmVcy+MWZkSImzu0NoSjHe0ZcdSa9G4RjFltX+eqgnGTkGJz2siC8tatGT
         znn4x4OOkqsuFeZ2gKI3kp378r6SvglnsSaGVMswYioKhRQnsUEKJHl+XP1UWzHfvyc0
         mBhSFdGefCU0NoT1AU3btyX4ilkRU4BR6NqBma77OSwE9sIhSgDrytPutVsRuS5Y1ri2
         qVaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796993917; x=1797598717;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SoqLU+wHX6dWxvky/Elq0uVQvQW47qSQMbgTf66ZVVk=;
        b=u20PcYuJXxD/j5KIIyHP6MWAhy43nkrCjqvpSV5oKsqd4yiMMq6I9lFUKUeXMDvR2X
         J+VND/3XnwKET9ydR/FXy07oo9W+axM5zY0jEPEUMLFDs+I/xBWFzmlDa+n8xgGuBQZA
         8DnwfgW2bvCaR1z15Wg6xROTrKL9nOrkLmEoCkvfJGbCPtB7V7rtgfeFb5Rytkh0YZ+H
         CqDhQbqVt4bClATyNdGw/TP7yPaNzZkP+Xyr76cD77Dmpivq/rE8FLSICfQTmrxuVgmo
         lkJ1ZmRtJRqgYT830Mx8BCOfanoEha11Fk68MYU17O5Yedy9K3uWG0nx/9mliRpnwyvU
         QM4Q==
X-Forwarded-Encrypted: i=1; AL+hErFdga3f+w45hQXenqgZ0X92tCKLsPOwSEJkc0iFJQ+sK+mwAlCXO8pk6xmyGLKivv8jKweUL9nPNStO4dEYxcXk@lists.infradead.org
X-Gm-Message-State: AB4q+uFgKWbtwlEw2aCBjA5BjxY5wum/1ZBPEjt/v8+Ij8MaceqMZj8b
	S3diIOAJVG41YSbSEPQAVYKHrilXwWAOLIu1TeVz0wP4CVOV+vIHj2Nk
X-Gm-Gg: AZFdTZeQlnr6j3mvHCNLX8OuZsqf4G4BkvEweytU8GFvFeKIt0B4CJg243IcZlcc6/x
	ChZPHmAD8wYVSn2A3RV5Ly6Z2JZfHVQhQcu1WbkiocHndzowXjbMDYeUaxF2JExU69euObhRK70
	JZtql55Cn3FcxkdUSiFqs1iMnyt7zV8uGNm/PUqqADkNugBJWH9EQVnc5Hk4tg0lI1EzRV4nRfd
	Tv7lZvKLJS0wlXF3HDCw8y3ngxvDyw0m34Oaj5YYWePcdpjIFpRUSoTWQY4t207uSX6DGnazhKO
	JC4zbLBf4lfuLJPN/vGBYYjo8CPLureLreNF7f2/tZj2USDc1PRvilxRUekMxNP5Q8eyCQ08TLT
	NAmKNRRrhu8ZmXU/p7Hsl4M5aAXtYOnnCTKVckqwCxhCDj/8lgWQ69/mm8z9m+J9wqfpeKk5hMM
	m3bwQf3p5Fb4puENqMj08dLFf0Wk2zCRBLUYwtkThFjiV+hEpZnurmLhnozhS6j1D7AXh6Kd0wF
	heJ4cvoKPDG4MBkURogkQMw1SmwgViY2i1YUgc1WwzQflMThcm/wrlpNIYyYcqRu+Hu+nCJID39
	cTrQFFykjQqOFrpk61OCi7hor591uK4XsMlUuJZzWzKaUp+AN4lhTPyxe7XfPfs8n+POYfs3ELb
	tb6wb35LOEGITW8AdY3WIvYdANOB14FLI0XEb/ftr0qsF7Z++ZTzzKEFR
X-Received: by 2002:a17:903:fa3:b0:2ef:f662:6bb9 with SMTP id d9443c01a7336-2f47b57ad2emr29236995ad.5.1796993917319;
        Fri, 11 Dec 2026 04:58:37 -0800 (PST)
Received: from [192.168.0.254] (KD059138194111.ppp-bb.dion.ne.jp. [59.138.194.111])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d99129esm17561045ad.34.2026.12.11.04.58.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:58:36 -0800 (PST)
From: Lee Youngjoon <getfeus@gmail.com>
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: ulfh@kernel.org, rafael@kernel.org, daniel.lezcano@kernel.org,
 christian.loehle@arm.com, krzk@kernel.org, linux-pm@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] cpuidle: psci: Skip Gaokun3 cluster power-down in s2idle
In-Reply-To: <CAPx+jO9eaUsyKuohm=zj_R1cZvPE7g3qXQJKtK8ePtz2i06BXw@mail.gmail.com>
References: <CA+m4KrBkbTK9CrQXQ5Oci0LoSJ+LisLhnRh8qj5dh=zDkOUSLw@mail.gmail.com>
 <CAPx+jO-14ZagX-mjrR26nnxmVT33gk1z_Pq_e8n_QofNWrmPag@mail.gmail.com>
 <179696968787.51584.15403150573113214875@gmail.com>
 <CAPx+jO9eaUsyKuohm=zj_R1cZvPE7g3qXQJKtK8ePtz2i06BXw@mail.gmail.com>
Date: Fri, 11 Dec 2026 21:58:33 +0900
Message-ID: <179699391397.41904.12634234885209554362@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_045838_232872_196B620E 
X-CRM114-Status: GOOD (  13.64  )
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ulf,

I retested the November 27 kernel on the same GK-W7X with firmware 2.18.
Both runs used the same kernel image, DTB and initramfs, with the
cluster state enabled and no PSCI workaround. I used the power button
to suspend and wake the machine, with the RTC alarm disabled.

With the original command line, the MSM display driver was active and
both UCSI ports had power-supply entries. On wake I saw the Huawei
logo, and the boot ID changed, reproducing the November 27 failure.

I then added only modprobe.blacklist=msm and confirmed that simpledrm
was driving the display. After about 61 seconds in suspend, the login
screen returned with the same boot ID. The cluster's genpd S2idle
counter went from 0 to 1 and Rejected stayed at 435. UCSI initialization
had also timed out before suspend in this run, so the comparison does
not isolate MSM as the cause.

The November 17 image also resumed with a cluster S2idle increment.
These are both local 7.3.4 builds. I still don't have an upstream
regression range or a trace of the PSCI argument in the failed run.

I have the machine here and can run further tests. If there's a
particular kernel revision, configuration or trace you'd like me to
try, I'd be happy to test it and report back.

Best regards,
Lee Youngjoon

