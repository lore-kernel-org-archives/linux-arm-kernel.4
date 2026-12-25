Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 574C6606A337
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 25 Dec 2026 19:18:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gN6mVtBG;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=oIx22LZX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QZcMJmW2Hvfl+m6Eyyt84DAt2LPVJH9julemL3SCY9k=; b=gN6mVtBGEdZle65ThNIZsix0Cy
	au+3VdZYB6QfiYn6JDju7euSC/SJJtfEje6OhdcivkMlYO8oOcbvFd2y4pOTcxGTRjVq18kEHRkJm
	n4uo3CeBMJhSMkXRBxt93Acq6O9rVJ1wBWHFjqdHSTCeZOqbnNbF3ws/+plUeW1P0mO71JN4K2pFu
	qJi1LQld5tCluLrRIvsVGXByWPr23GNlndcvtSsUNFrQZ/PBRpP4WSbRLgDN0fwWjZ91uicQcBDbp
	IW/An7p9ragMw4YQpB7/eNoT2DtKHSr4GF5LywJKENMeP4lTsx/0a28uLIg2fG0PGsUjyRYyoOMTy
	7Olr44gw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhAnz-0000000GhXS-0qpL;
	Fri, 25 Dec 2026 19:18:19 +0000
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhAnt-0000000GhWD-2dsU
	for linux-arm-kernel@lists.infradead.org;
	Fri, 25 Dec 2026 19:18:17 +0000
Received: by mail-wm1-x32c.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso23595585e9.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 25 Dec 2026 11:18:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798226292; x=1798831092; darn=lists.infradead.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=QZcMJmW2Hvfl+m6Eyyt84DAt2LPVJH9julemL3SCY9k=;
        b=oIx22LZXsnwxGG6lYabjqF0PVTNJwQuQ7y2vgKZ1+NVcQkTJ2YqOPUvKEYHkBGcJ2o
         htz+Yf1YVjw4crbo+iMohzu0xuF+AkPxtuekcLCikeKjmTtHHsFC5wmp3eIO2RW73oF6
         vlC4iVPWEdzi9a0pwHS8mqmIE8Ob8zpbyqhKo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798226292; x=1798831092;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QZcMJmW2Hvfl+m6Eyyt84DAt2LPVJH9julemL3SCY9k=;
        b=yo9wksOoe2qnxVYhbWGnD92J0DvPV/7CWGvDLLwLwE1NliN/riWCA1uxDoyvE0aAom
         DlnKnZ/Np/9dGSQMOwrZPZUOAvPTRnoOwTxT8qs7xDlT20n2GLdZPptSe0hCLLvapRH9
         JC5ReTQdpUxn3J9cog3nBgzwYkZw4hoipdiJnovxPO/NFQEfa4AtxiwVMTXw/rXC/EvZ
         vrfaw8t9ddH6tg43e/dG4V5ZcCyHEwmXRER+uH+2/uoIbPbkK/VJ91ibKUL6+Bk2k7uP
         IKdE2ocpA6G6LLQJOwi9eqzsFbbxxiU+JGbmWFt3KzKYC4/gXsPRg+vEMzns+uCQM+tR
         9j0w==
X-Forwarded-Encrypted: i=1; AL+hErH0EFehx6czkWHh0LsfPPL2BFSDQImzpHOVVolcpB0OSXMG2t6qKoxwRn1wQBtDuA1dng2Fcch5XtAQc9murcVh@lists.infradead.org
X-Gm-Message-State: AB4q+uEunz11p9a5w/tma2xL3OquMdaqYQ2+yab6i97qJFyDArTt+Y19
	tcuIRqP1e5xzslyLGZ9fCx16UEW+WjoVbE5KuQ7342Wua0McyevXbMa2wJJ1e/EivWc=
X-Gm-Gg: AZFdTZeYnKyeEZ+KUAIcM2MtjqRfDNQGQcfSItm4kauu0ganM6JHiJjc2QdRnofRJYr
	epUl17nyDEeoKUtk0NjfIyyNP92HwYgmaWKO9di8oNRxvkqMa6bKapwDEAA31L6O0iaNLl9Lv0d
	Jhfvc+u/1/pORgCfok1uk5KclVticcnOZunveUFZksagoqCRyHGO3hsEtfoG/l2/4ouXJ+Hm9K0
	ESApLbpebtrGRt4xooGI5PenWdcAuYATGHIscDv6z588BcTaCfuN6A1uZbuZonl5qyMIU/DOdcp
	b9MxpAhgx8+acEqPQaf91i7XTvZsu9+xKoTrsfbTAeAqCuw7alR6YGd1QNrRXZIZr/ASXGMZatJ
	eZIfNJ2B3N8WIB2uuTbmcKCbaPzv3GJsSMIhWnu5lx6wCYzkagXgHZU8Y9I1DHNnYjeu4Y91iRV
	OPaAIXHvJeDQ5dU2XBjQ5/Fn93vIn80sCfoWsTNeQT8qdfJmdzx2J7tBe+VpHKmbqZHWTm8VJak
	Z3oH4/qErDAAfPV0uVeK6vHCyp4w1WmBSpchdOanrJqBB6H71kuwmueVdpW38/jSG0RUTv4xTVJ
	xTUmCqKsZQ5bZadkobAvAAu/AhcFKx3UJYVlfhCDWziHZhP8GmtvcCrh57FSUTgo+FgbpqyU5BU
	dodRidzXMNbggTpJOghAJ1vey81WtW8LpK3FIYs2xHX/J9g4QpI1e99Ys8v9v/T6BdNBs7DtKSU
	tCoEkGaiNT9a9zTeT0HwURvTWCTdyPeRBzUW4ididuC38VYnVMok2LwzKbGFj5yuQobdvq9rVKn
	y2MqJpZ
X-Received: by 2002:a05:600c:3e11:b0:4bd:c5d1:e11f with SMTP id 5b1f17b1804b1-4bdcf8ed148mr207644025e9.34.1798226291854;
        Fri, 25 Dec 2026 11:18:11 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a00::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb734a072sm440508825e9.8.2026.12.25.11.18.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 11:18:11 -0800 (PST)
Date: Fri, 25 Dec 2026 19:18:09 +0000
From: Chris Down <chris@chrisdown.name>
To: Damian Dinoiu <ddinoiu@amazon.de>
Cc: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Baoquan He <baoquan.he@linux.dev>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, David Woodhouse <dwmw@amazon.co.uk>,
	Evangelos Petrongonas <epetron@amazon.de>,
	nh-open-source@amazon.com, liveupdate@lists.linux.dev,
	kexec@lists.infradead.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [RFC PATCH 11/13] liveupdate: cpu_preserve: Check parked CPUs by
 hardware id at boot
Message-ID: <ay7Bcexyv5eql8Tc@chrisdown.name>
References: <20261224124132.27270-1-ddinoiu@amazon.de>
 <20261224124132.27270-12-ddinoiu@amazon.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261224124132.27270-12-ddinoiu@amazon.de>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_111813_781331_DDF6CBCF 
X-CRM114-Status: GOOD (  10.56  )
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Damian,

Damian Dinoiu writes:
>refuse the handover: hide no CPU and keep the previous kernel's CPU
>memory reserved, and let the CPU files of the handover name no CPU.
>The parked CPUs stay parked, since CPU_ON fails for them. Refuse the

Well, that only holds until the next kexec, the kernel after it can reuse
it while the CPUs are still running from it.

arm64 already refuses kexec when CPUs are stuck in the kernel, but a failed
CPU_ON doesn't count towards that. Maybe a refused handover should do so so
that the next kexec fails instead? Either way we should think about this
more.

Thanks,

Chris

