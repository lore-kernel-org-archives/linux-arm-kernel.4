Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50EF4606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 09:16:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lC4SwubR;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cxAo4l8H
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=K1GTf89SoXJI176CMLaf9poxypeHVHadnp6xR4dK/1s=; b=lC4SwubRreF6NA
	ZMo7zLCEfD9sngSv9T94OxGFWqUv8dXvBjfTq0V+81SOEjLC7hj/RtmpqO88cRHHzW0kurN5L9mGB
	1kMyOVQ2s1VkQFuFZMwTlGWj4T1EpHYWA3/Q6iMD8QerUA07rHwrSqDYsLL5XXLpxZVkEue6/Fu81
	GdIlrPYPh1DrlcgpBqZg9SE8KUjw21jYzsb3c8q/wlfcd8YKjv0md2LZh4LlQ7TlEb9ENK6hnHJn+
	HfqYSF5vBwqcNEbW5JX8LyrRhWNL78BuGtIElH8drgrwqp+9jO6ciunLGpORtXaIpbCUEdzQ31csx
	RJUGt8b2zmZiMMstD2ig==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xarIj-00000008atP-403r;
	Tue, 08 Dec 2026 09:15:57 +0000
Received: from mail-dy1-x1334.google.com ([2607:f8b0:4864:20::1334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xarIe-00000008asH-2e7g
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 09:15:56 +0000
Received: by mail-dy1-x1334.google.com with SMTP id 5a478bee46e88-38692f62b22so8944034eec.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 01:15:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796721352; x=1797326152; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K1GTf89SoXJI176CMLaf9poxypeHVHadnp6xR4dK/1s=;
        b=cxAo4l8Hlra10Wxdu0wYjxmSxttslgZxPnCk3RSCU2aORZYzqi9Zz4dDGUwW1IAsfH
         bolvTw89paGt0DiBqX7QhiNq7Luw8CBQ5HO37FULBJwNQbUSshJYOl2vHjtYLMzV9pCl
         5KYvgnabt1EsRoiLpQct/TYYwKL7tSU+4SnRlsjIS0JiGAVZcCjl1ea6Rbz+hawmNv8s
         1a6N+Syny0FsgupPrFlQ3aw/gVTah+hly4SXjNnZmeISLn/M11g07h/F8G6mvATinu3w
         3PGZnVSNKMfdFzMrGWPQS7gw81hGkw2BWLYOCA626wiYdagAqpTZfQJweNFLYz3/GWWp
         /F9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796721352; x=1797326152;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K1GTf89SoXJI176CMLaf9poxypeHVHadnp6xR4dK/1s=;
        b=RtW/rD6EOfUzzxs2HPJVfUROx5f27XDE/wpppKa1k+7UVs6hOML+yDYW+ZKXpMPMuA
         /zZeeYt7PICFy3plB+iPw9HsG1b+6li4ZIPWO/4Tl+HisSipXqEgdyfuLVJeLfwsBOda
         faRnUd6QzlRiM20FMkkKJcCQFJQyDH0wRtRiYvQu1kJu1ww/OS7H0XvdYyQQL7+uefee
         jILUC1qST+txVfiBLFLTlNRipKl79MKPjlB3exy9lK5Lp/fgDu2caAD1K0+/uC1UlhQQ
         fEaFWBMCY6iBhaHGf7/4JxJrlljjNVJm+K7/JJAKFBFjgF/xhllIlMvREz6P6fdVHeH6
         maEA==
X-Forwarded-Encrypted: i=1; AL+hErFp8hdp3kDk86jyMJSHt9u/wMtk5UhNrFoPE2oL4rusXRNvkEiJ9qGqh8T55SJtrpc7NeKd9g5/bRjxAv6MhPa5@lists.infradead.org
X-Gm-Message-State: AB4q+uGoaZLdftocYYxOVODC2wOOCV+Il3z8Bo5hs/KFiTYZnOP2M6b2
	Uy3cvYtkBLTC7yIOIolQH7EjjLC/XMjEe4O7CJNVMheCToHV/V/8mx0=
X-Gm-Gg: AZFdTZcQfBPkTEyo8KJxokVt8VA39E/pJfs16/8OIRuXotuIeTyG6oI6kEC+hqinMJb
	FigwSgzMkmj1f7NEixJZ9pTpKa5qLr56PsJnlEWoBMrQn3EEAnjjvE6x51qEWcUSjUNe/TBEvO6
	0AeYoTh3jD4ksgnqSTOIQc6D9eavJsFA+/DUXXeoyRNVLDRJH0xSsQgFb0RidMK5gPPK6catV0R
	AGPFVARASGGIq3b7vpdmweoz5Htj9pCKjVkc2ntZgC0Jm9WMUoAuWEn5ypZfVWDJ1/TSAGY1XzT
	tD+dtNqB8GNl0ufvJtnjpAG7tJzmgx2ZSgYo4SDFKAhz0QE61K26Bbadehgwr3COHtlKSJhmfqe
	9JV+/rC3Ny1MrzjYfxW9WQfoiK48RXu/vujF3QhcyjoIGavy8ZCrnspLcV7OKin697PsEPoC8pA
	fFqLFjOPGjbCwCNgWfap7iJNcc4wCz67UF7IFZWO1xMk4E2LKtW296+jZ0BSVQNT8DQGSoaCPqS
	lj7m/ACWuDXwUwFzS7D8tBqmgDJQhBoaH3tL8xxEf5mPOMybgAWrISnFkToD5hve+tacrH/phPt
	DENU6IeSY2qRdMrPgTPnsl5lnTxItVJRGvL+OM7lEkxaHn69F957WH7RARoiRCedIRGzH3vB6cn
	jFkfFQEwh42k=
X-Received: by 2002:a05:7300:430b:b0:384:988d:6ec2 with SMTP id 5a478bee46e88-387521f68dfmr21539392eec.33.1796721351362;
        Tue, 08 Dec 2026 01:15:51 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([106.221.69.127])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387522491dasm54172712eec.28.2026.12.08.01.15.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:15:50 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: jic23@kernel.org
Cc: andy@kernel.org,
	antoniu.miclaus@analog.com,
	asahi@lists.linux.dev,
	atharvatiwarilinuxdev@gmail.com,
	bp@alien8.de,
	brgl@kernel.org,
	dave.hansen@linux.intel.com,
	dlechner@baylibre.com,
	j@jannau.net,
	lenb@kernel.org,
	linusw@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	linux@roeck-us.net,
	mfd@lists.linux.dev,
	neal@gompa.dev,
	nuno.sa@analog.com,
	pv4k@odayny.com,
	rafael@kernel.org,
	sven@kernel.org,
	x86@kernel.org
Subject: Re: [PATCH 05/14] iio/accel: add driver for apple SMS
Date: Tue,  8 Dec 2026 04:15:38 -0500
Message-ID: <20261208091538.5389-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261206230741.12ba0f93@jic23-hlaptop>
References: <20261206230741.12ba0f93@jic23-hlaptop>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_011554_547693_01DA6DB9 
X-CRM114-Status: GOOD (  19.12  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Orientation is a less obvious fit.
       case SMC_INT_SMS_ORIENTATION:
               code = IIO_MOD_EVENT_CODE(IIO_ACCEL, 0, IIO_MOD_X_OR_Y_OR_Z,
                                         IIO_EV_TYPE_CHANGE, IIO_EV_DIR_NONE);
               break;

> Normally that's just a course threshold on a specific accelerometer axis and
> so has a clean mapping.  Might as simple as whatever axis is normally down when
> laptop is on the desk has a reduction in magnitude to the point that some other
> axis must be 'more down'.
> 
> Do we have any info on what triggers it in this case?  A bit of experimentation
> on moving the laptop through various orientation changes might allow it
> to be figured out and perhaps we can map it to something simpler!
> 
> A directionless change event on 'something' is rather non obvious.
> 
> There are a few events that are really non obvious mappings due to complex
> maths (double tap for example) for those we have no way to describe them
> generically.
> 
> Here if we were to have an ORIENTATION event, it could mean radically different
> things on different devices, hence we need a more precise definition if possible.
> 
> Jonathan

I did not get any orientation interrupt at all, i am just as clueless as you are.
It might be that the interrupt is only available on even older macs, But I can't really
confirm, As I have no way to know.
On macOS Any SMS interrupt just notifies the AHCI driver and prints the interrupt's name as debug info

I have tried:
	- Setting the mac upside down
	- Setting the mac sideways
	- Dropping it (Created a lot of DROP interrupts and a SHOCK interrupt)

If you have any other idea's i can test that aswell.

