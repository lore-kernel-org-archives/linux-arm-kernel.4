Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44464606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 13:23:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=h2xvqpAo;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z1CHEwxm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=L0P7ORqZNBHQqZ0HChTo5hTL0guWcumPuKNzUlGTKYM=; b=h2xvqpAo/KYl5T
	2A/pAT20TfBsfeO58kqee6Jth/5UllvRZ55S+JwBssXhJBEMZH1d3n86WzgAQ/H1C9Zv574i+s29K
	CR5nLh5FCpb99spQGLAqIC7karNXfn9IbBKsmShDB22MzIR5pKaQ7DS8CtKRgGumRJZ8lPZ0KUi3w
	ClKAY060uKDapRKuBgWseZdSGvriP+ELe6Gwo3kldSy1LL+Vt2RichAMJUEWVnTQnhovzByonYU18
	TZodPQtfL44Zv7o688bYYiuQs7++x6L1Xdd6/4xwr5uCGZ/HXosXDBpkoyQcb6EiNpwih8V8fg8pw
	RV9oicPJ8yvk/7iH9DNQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfzpR-0000000AkEs-0ko6;
	Tue, 22 Dec 2026 13:22:57 +0000
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfzpP-0000000AkE9-034B
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 13:22:56 +0000
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso6009735e9.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 05:22:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797945773; x=1798550573; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=L0P7ORqZNBHQqZ0HChTo5hTL0guWcumPuKNzUlGTKYM=;
        b=Z1CHEwxmTYt1fupYCiNBzvuxi0/+InkQn9z9qB32nAY27j+dHdSWaRqfKcqF5Axjuk
         1DJH6y0C/vvWxZH20r+7fc8lXiWvrwk+k9pSOWEGPJDUH7pdBsvO2nb8Nzs33Lwhgf+t
         FFt7Q8MWbcBALIMH7yx4E21Yo7rpc5ZPUZ/KjSRGwK9PgYDCzvAoholNjKC9cUeFWSEz
         IwKF3kTBqL3G2URHK5WMKMlRdjRR3M3wqZuIYszZ9CUQlP831vItzVP/M1fUJ+6BBk3j
         W69RaBGdJvFlSEM23j60KUNnb8UKRDx3DPf3z7Oee6BRJElYSgZMT6RDMRuy2tY3XRfP
         FhUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797945773; x=1798550573;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L0P7ORqZNBHQqZ0HChTo5hTL0guWcumPuKNzUlGTKYM=;
        b=MHpn3Khkog96ghBkhK/ZEeG/FGx5kdiJ0PSOEQ/cvr1E5mzypKrbtjPM9EiPNTgzfU
         nKKDAaOzI6KxLDNehUT7bOjSQD2oc1cA2oKypDS51tAfV0BWsSB52gQIADdYs7Anm0Q/
         fVCIBZPFlsMRnAY7OsqND5dKzogzUrd7URJKPSEyDiJXKGfcy8xCSDx3YqS8GJ9e2Xa5
         QhMQi4L4fqyEgLNXiQVgQdmmjh80vh53ORi5uuHFJnP2C0wK4QtbmPjzZ1Wi4KbVVgZb
         eKLUyGrkKvvyFwJk8HzcoAj+GTfQrq7QN8NujCCZDSIC7ANvFNLPnspuNDUtjfxQfJTw
         OZ+A==
X-Forwarded-Encrypted: i=1; AL+hErGjsP5kpsvqheQwWZY2Q7KnbSmmsEeroRNr8dQ+YlFmn6IReZ4QiDCjB1e5cOsrLlMEyfCPtTMCqGhn73lycSc0@lists.infradead.org
X-Gm-Message-State: AB4q+uFQzkxwkYU1qs2+QM5aek6jsUyCehqnFcJUuc/rccuZAZHLOGvA
	0s2z66c4p5M1ZstN5pkhB7XJvIMZJrGnBK6CX7IQdEUmRwQE/QDIOkq8
X-Gm-Gg: AZFdTZdVlbkFrsX0jMD3CmmHl5eVojx0IFWGXE5HOid5sIAPrrIm5dr0bJqjaMpCDiu
	Vb++TR9JOjAUmE4WYnVqnEGe7QyXFi4eY8Vz8bSrDWrgLcWgF/KO/6WKmUICJF8M56p0ZIddoON
	sg/XOsWgUBlfov+XyokY6ATCMElFy2hV74QCVSSXQKWRO9m4dCmeE7s0oDwKQfvMBcGdmf4me1i
	rAiZr63ZkCuaqmJf5+pXghZ/f+EXFqpKHh7X356g2oC4cULxzuZvERhVDYgQVUVAJv0sW+4z3CI
	witAxuxuJ7if7zY+kKhkXRN2HwZrLcQoKKAq6pHe+VuaS0JtbdgDwZEAyQ/AaskcqiMrt3LRDGE
	g/xUdVoojZIqYd9UmqNn33TBLkin/MXTyxl0eF0m9DGci1WKRUGaBJdo09McUKc3xM0hxfdRMLX
	8sK4zpMgyoiBzIvuAYVNAjYvcihi4xqRW9gb64YCYMDgjnRHWYrEKMFscE5w1whBQgvqAWywVD0
	5OlvyNvJNAF43AWa/T+6vaW/OOIBuVlsITLRPXY+8fXurBuJhF2/Hm8ajIEEM5AkwCjd3c3bkY4
	U+I4l8/PLrP9h2EnH3yNinFzGznRqU+SBR7fHQzPSZN495kQod0Ag4o0Gbyo6jX1tfaKabDIf6O
	OYniMkHfyJILoplFWoAAKWNt6TzOA1i/W6A==
X-Received: by 2002:a05:600c:4f4e:b0:4bb:68b9:f610 with SMTP id 5b1f17b1804b1-4bdcf8bd431mr33852955e9.9.1797945773013;
        Tue, 22 Dec 2026 05:22:53 -0800 (PST)
Received: from lorenzcoder.home (217-149-165-214.nat.highway.telekom.at. [217.149.165.214])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4fe89esm270141115e9.15.2026.12.22.05.22.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:22:52 -0800 (PST)
From: Lorenz Barta <lorenz.b.barta@gmail.com>
To: error27@gmail.com
Cc: gregkh@linuxfoundation.org,
	jernej.skrabec@gmail.com,
	linux-arm-kernel@lists.infradead.org,
	linux-media@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux-sunxi@lists.linux.dev,
	mchehab@kernel.org,
	mripard@kernel.org,
	paulk@sys-base.io,
	samuel@sholland.org,
	wens@kernel.org
Subject: Re: [PATCH] staging: media: sunxi: cedrus: align arguments with open parenthesis
Date: Tue, 22 Dec 2026 14:22:43 +0100
Message-ID: <20261222132249.54344-1-lorenz.b.barta@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <ayp0xSla3hptcnmS@stanley.mountain>
References: <ayp0xSla3hptcnmS@stanley.mountain>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_052255_054073_900A4648 
X-CRM114-Status: GOOD (  10.22  )
X-Spam-Score: 0.4 (/)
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

On Tue, Dec 22, 2026 at 04:01:57PM +0300, Dan Carpenter wrote:
> On Tue, Dec 22, 2026 at 01:39:43PM +0100, Lorenz Barta wrote:
> > Align multi-line function call arguments with the opening parenthesis in
> > cedrus_device_run() to match the Linux kernel coding style. Some lines
> > exceed 100 columns due to long V4L2 control macro names.
>
> So, you're just exchanging one checkpatch warning for another...  The
> original was better.

Hi Dan,

Thanks for the review and the explanation. That makes sense — I will
drop this patch and avoid trading checkpatch warnings in the future.

Best regards,
Lorenz

