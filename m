Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37DB0606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 15:16:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HnRoXtu+;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=mqD5UxXk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ak5Q+WZcT0t0YnIvkd6RB9VZOb6ZPl37hrcWhP1jZJ0=; b=HnRoXtu+G+/7K36xgWMX5DWH2w
	1wjfOJ1zdaH98yLDc5XE3gJUOaJfAoVVnqAvT7/uSx3rCved7hHjLL1uYvUIRqoO6YUaBycVf93Fs
	92rVUJiU7PRw++3aM8MSMUF1vwF2ZgqKMFdaofOGEhzpcNxToLRSZEE1FHtfDB8niXmBdtdCHj4Zx
	7hwvefhWrlhEYYiDS9ruzDLvZMx0pUNSZeEgXLqMan+Y2NTYcNoM75fby8qaGBL8CgMI9f+DL/UVt
	FUQHxigEaebfnnOr4IQpnkFKkhOkzOEAivJbjjDiW91cLE9bs9DDmtUIDJ0bJEGq2/TG0BjbMuA/C
	IVXjhaRg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIdt-00000006Ql3-00IQ;
	Sun, 20 Dec 2026 15:16:09 +0000
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIdq-00000006Qk0-0oce
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 15:16:07 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso1203875e9.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 07:16:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797779764; x=1798384564; darn=lists.infradead.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ak5Q+WZcT0t0YnIvkd6RB9VZOb6ZPl37hrcWhP1jZJ0=;
        b=mqD5UxXk/jFiBzYDDQy05Q38O2KX5t3vHMytuZgFgoebt6rWSRYfszzC3x22lAorQg
         zqrkPjPD2FudyY2ve6Ker0tNvJ5iRW9to2pA2MYb8l2W6iDm4Z50ZXFfOfT0AwY35pL6
         KspO49fMMuyRulu5J80henwYB3xaFppDJCOyk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797779764; x=1798384564;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ak5Q+WZcT0t0YnIvkd6RB9VZOb6ZPl37hrcWhP1jZJ0=;
        b=t7LVcybJh41TUa+kl5wKMm87wQegDAUbc0ce93Zmed/2KkQB7Te+1mB8wmuQB+4IZ4
         y+weqaQIi3KgjeDeSPxCm8X24NHlb2J4sRFxPKlidX2eSCwIYvRhScdDp4QXIjRU7ivq
         8krmz9Sv0A+/SpEwAs/bXbryLPGgzEKAtrIBRIcjsVb8NvOFgiVMtfJuhOdVAqMZ+2Ml
         iefUc149GtvWqPE0Ixibs7xZI5F11q0z+mDMaw/qYAUFRewNuWQXUgM1ZlHLAzyDPPcX
         QYBcClqIIJm9DDzwyLSA2b/FPf+EXJ8EJ/6QIE6LqC1FLW6HTO6i7kA6AQJA6WgYbZ9r
         Fl/g==
X-Forwarded-Encrypted: i=1; AL+hErFkzee6jlUunZTXcAP0Ap56CKnCqG6ikFHhe9bxXwh+PzHRu26ZOsmXW5vLJODQG4tAs4s/PteaCU102svowPOE@lists.infradead.org
X-Gm-Message-State: AB4q+uGGUMw7mW/8YNfrXN7HAIRflzXXt7/uIfk/fuTJ4BwmxrzA0L1k
	7JgCN630+MGxyhZmGOWFJEvR8T/RZh1RzgemewRsc3Y/cPUIScWgxmuF8u8nqF91IlY=
X-Gm-Gg: AZFdTZdDXXQxOK/w4GPAYyiPmW3f/liRru6MHYgFjsgNE54+/8t0u4buwig5pnW6RFX
	pBkL+CGa3ed1GAK0vEIKs2DPe2+q8ziDhGN1RSwIgT9wOcjhxnOEvhkEJuTtwGZTVDAhe64DZXu
	lYcnVWfIwGSDY6pxa/c9NmObII+ZNoJpCVdxbO+3Iz0SGg2pedrAjfsWwKHRKd3ngIIx0NBgasY
	IlhW93oXXfN1eq2NNHlrQxISWLaB0UVFvWkCVIwtqYsDtyOpu1r7pTX6WlVo0CZTISGmR1+4QYt
	41Et9MhEHOlIgk0FsAbIUcMrsNMAOokSJK+h2WXNwQcNvDwd7dfCz8hTlb0TxWb2IhYNDiODFZ4
	xTXY+UIV1X55oV7Pv5f/eplhc47uC7X3DdpAaQlEEjfURpT1Yo+xq/eu4jG4vGFia2LHfpr6prY
	r33fXYwYkwDWxJA/mYmiFZqKgrx2HziaGwe3BQUatwWssch89fYYh4XZCvfqSeSk6sIWoT+eMyo
	T6HnnAnJBYDTM3ImV//Mbfl2fOmkgyzfa2klawLQQYLrWUSMgMCrZO80G0+0tL4Naci3RnnRVn7
	IBtQpb2exI+GMbeKUtr4dv6wIIHsc2+L8j85nrizh7dZFIsMEoqKTzgDPVL59xDBpgLvIGobL8A
	QcB8xzRfZAyxR42Rcm44zRaUOFSTqZHNZU7RHdoI1XT7+jrDnXppOkJoPaANrRTbol+Q0sA3KaJ
	Tq4qP4LK8ylVbPQyNplxal7ADDSf0tw/+/ZA/4bYOsaOlusUUjRx8r1GJ0aCP4v0nHZqBcrEEzh
	6Jm5aRFhVhtplcPhY104x0+QpHAsThiOC1qBu9RDWg=
X-Received: by 2002:a05:600c:64c8:b0:4bd:c099:7cba with SMTP id 5b1f17b1804b1-4bdc0997d87mr21801845e9.31.1797779764314;
        Sun, 20 Dec 2026 07:16:04 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f71f3sm148734245e9.12.2026.12.20.07.16.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 07:16:03 -0800 (PST)
Date: Sun, 20 Dec 2026 07:16:02 -0800
From: Chris Down <chris@chrisdown.name>
To: Mukesh Pilaniya <mpilaniy@redhat.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Baoquan He <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <tatashin@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>,
	Nick Terrell <terrelln@fb.com>, David Sterba <dsterba@suse.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	kexec@lists.infradead.org, linux-doc@vger.kernel.org
Subject: Re: [PATCH v4 0/3] arm64: kexec_file: load EFI zboot images directly
Message-ID: <ayfxMnMTdmnxzQ2q@chrisdown.name>
References: <20261218-zboot-loader-v4-0-40c431cd185c@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218-zboot-loader-v4-0-40c431cd185c@redhat.com>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_071606_250333_FB3F6395 
X-CRM114-Status: UNSURE (   8.05  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mukesh,

Thanks for asking before carrying my tags over. I've looked through v4 and
retested it and all looks good.

For the series:

Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>

Chris

