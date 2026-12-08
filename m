Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 981CF606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 18:01:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SNO1lOx2;
	dkim=pass (2048-bit key, unprotected) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=BbMJ+1uo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xlMPzVGzrg3ClakBaTcHnca6szH/iWGiPg6dhAdzEFs=; b=SNO1lOx206tn+m
	DKXHACDCSYbt/PhEP/M47rSb6QiZWISh9nBE76wzn8LrDgVX5tLlQSYkwy8+N2jXMSJfX+zDB1YZw
	qYq/Rw3zen5iAdznKyQB3NTXkxUb0LTiT7fI/OnEB/YL48B1iZnen7eQULBO+UmIZbHh9S03QqPMf
	6nhRjp876Ixk8eR7WUmu3xpMoksPUU+mkUE8E+4xnPZoUOWECt7aOcDCFUgdYS+RJvj48oDls6Q0J
	0Na1Ak8CsV5z66kqSHiOLmD8zV6yoRMno1k143/hIJ+fIwW4QEi7BTNg7cD13ken+EvsJkjF8kRMO
	cCLWRaAk5g4qis/ClTRg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xazUz-00000009uug-20jq;
	Tue, 08 Dec 2026 18:01:09 +0000
Received: from fanzine2.igalia.com ([213.97.179.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xazUw-00000009uto-26kr
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 18:01:08 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
	MIME-Version:Date:Message-ID:From:Reply-To;
	bh=xlMPzVGzrg3ClakBaTcHnca6szH/iWGiPg6dhAdzEFs=; t=1796752866; x=2112112866; 
	b=BbMJ+1uo26/1ql5I3QJ1JPC0/yIXI/8tNsepgUUtn248tPhJN93U8Fcxf5JP1rEYFLo0rc8O2uO
	7UxUfdypZPlongWhapBVGGsQxND6dHMSiVt1ktkVMeuK/3R8hrX8sVj675E7/7NS0XJpSqObRb232
	rpXwbyEAg6TbRuJfKQHQIltYyFAtxmDYsTp/ZofuON2cstv8MJz0UApXQWzAQ0M0F0uP7o4b6iYN1
	oHdZv+nc8bbGWGG2V/qBcN3JN5r+jSM0zPYcOFggLR+iYtho3+L7ss7mO3ZAtECsrcB3yMbwDmQwe
	cV0W1Jhqr1UsQ16qNPaYyN1E+vRHDVNlnqAA==;
Received: from [191.19.134.178] (helo=[192.168.15.100])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
	(envelope-from <andrealmeid@igalia.com>)
	id 1xazUp-00000003acC-38p6;
	Tue, 08 Dec 2026 19:00:59 +0100
Message-ID: <843170f8-0714-407c-95eb-d8aa01cad183@igalia.com>
Date: Tue, 8 Dec 2026 15:01:04 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 0/3] arm64: vdso: Implement
 __vdso_futex_robust_try_unlock()
To: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>
Cc: linux-arm-kernel@lists.infradead.org,
 Peter Zijlstra <peterz@infradead.org>,
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
 Darren Hart <dvhart@infradead.org>, Thomas Gleixner <tglx@kernel.org>,
 Uros Bizjak <ubizjak@gmail.com>, Arnd Bergmann <arnd@arndb.de>,
 Davidlohr Bueso <dave@stgolabs.net>, Ingo Molnar <mingo@kernel.org>,
 =?UTF-8?Q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 linux-kernel@vger.kernel.org, linux-arch@vger.kernel.org,
 kernel-dev@igalia.com, Florian Weimer <fweimer@redhat.com>
References: <20261105-tonyk-robust_arm-v10-0-366ed4a3435b@igalia.com>
Content-Language: en-US
From: =?UTF-8?Q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>
In-Reply-To: <20261105-tonyk-robust_arm-v10-0-366ed4a3435b@igalia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_100106_860741_E480E245 
X-CRM114-Status: UNSURE (   6.48  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-7.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Em 05/11/2026 23:23, André Almeida escreveu:
> Hi folks,
> 
> This is my take on implementing the new vDSO for unlocking a robust futex in
> arm64. If you don't know what's that, Thomas wrote a good summary,
> including the motivation for this work and the x86 implementation:
Gentle ping on this series.

