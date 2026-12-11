Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D370606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 17:23:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dEgJms+s;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UIdQ+NvA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Date:Message-ID:References:In-Reply-To:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bihOKP7QfrnKJKN/uYDsJ3s9YG9uOFttu7GoXK6tW+c=; b=dEgJms+sObwtl0fHCJawx46rz8
	QXfZ5kVVU+04MCX+jXxYDkRch363wGgU59em2NfpU+084l2E3JHa0CGw7t2eIHl0M0IcI7S9m17Tl
	CPZe0meZcLK0BLt+jms4ZInvckrmE4ZHXD53OYKpaHKokRIZXX2OpVV8EafTiohYcZgSsNbFV08bR
	qGwmL3TSClpPj+W+60oC37BPOZxb6Hrmx3hK+3fy+RFUxe8Ypuo8n4Nd5k4kwSjgU2l4BfIoh/Htt
	VmNEKv2BVyO4RqE8PXGMNOJcZT6zjy4SIbXYp8sjJTLKpLP5PUTI2F9PtbuJWmIfIrHllRFCvmxti
	CMSgVRog==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4LB-00000001RkR-1az1;
	Fri, 11 Dec 2026 17:23:29 +0000
Received: from mail-pg1-x547.google.com ([2607:f8b0:4864:20::547])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4L6-00000001Rho-3f4k
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 17:23:26 +0000
Received: by mail-pg1-x547.google.com with SMTP id 41be03b00d2f7-cd0cf3b1c70so961156a12.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 09:23:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797009803; x=1797614603; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:date:message-id:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bihOKP7QfrnKJKN/uYDsJ3s9YG9uOFttu7GoXK6tW+c=;
        b=UIdQ+NvA4Y9M+r1Is6UexgCxsuumxpdVjt934H6oM7Cjs2gKI51KAgjQ3tVI35QeXG
         2HWf1GI4Jh6iScU74MQBuZM/qMzdRzdQfK45fM/hJZeqdqSTS3DrPGaScZxNkhS9qoXn
         OM7VRUbN5Gk/RMlwnBnONdMelNDc9aLAuRMraZy7SDT+9tq28Sax5qWxkKKiYDMjGdCV
         3hIIfJeT/ivLaSH0K7f/P7BMRCAnzeerFmLKyzMoKkZBVTl2XF/rFSL4QDh3LvuhTscC
         LzzjTdUmYuJrH9bIIHKtSX3YvJojcUWO7fNWrYHBty/ieC6pdyAhjpTHj7bgtPtHSRZT
         sb1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797009803; x=1797614603;
        h=content-type:cc:to:from:subject:date:message-id:references
         :in-reply-to:mime-version:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bihOKP7QfrnKJKN/uYDsJ3s9YG9uOFttu7GoXK6tW+c=;
        b=Q4RF4UAHYN6gKmfChpDunWxVEi/dCRuwggK6oEFmkPEAq/HqfA2P5H05POEH25qC//
         d9KpkAkynbhOwsSXXvJfvYp0XAcWVnIvKTex09m0X1OaTQZIjHgd8SDOmUOGg8GH5VrJ
         1D2KIG95pIBWiPxsMREF5dfpt9zoHmSoh0dXu4PUEdDO1PzyiMhe6mqF/ssEcqAGimE7
         NdgPWi6hk9U9glHem/o3AmsRPuUCxxAzlpOgE5RnWStBDufMkW6EPM+KU+GHoM7Sglid
         4n4Au5dZVGsIwTJQamACzfdvJrs7ZD6i7rROvGs67YfO0TPBtf/WkP4Ad12Dl5LaXfzR
         q3KA==
X-Forwarded-Encrypted: i=1; AL+hErFkK/LTtHwWpLWjLjz4xEk9Cs7G3cto/1sc84QHL2FAKwUPFFiVtbtjGShNLGsrpiC2ivi8oTSeLonI3oO1+0Dn@lists.infradead.org
X-Gm-Message-State: APuU4Z9xmDS/P/F4YT9n/5IlZNMVCEHi31GFlYgBuSfAZGmsjZ3qNYdP
	npRjCrL4Eh5st9z6oOHZrUF1Vf2/nzLpWz91fR8lFTlRKBp1jeQaIcZ3ZSAG6ydCpHDMh8OanL5
	pNaK+nw9ITqlR8kig/cBozw==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Received: from pgcll8-n2.prod.google.com ([2002:a05:6a02:8e08:20b0:ce1:7808:f30c])
 (user=ericchancf job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a20:10f4:b0:400:36ed:370 with SMTP id adf61e73a8af0-41f3228d91cmr3727830637.24.1797009803215;
 Fri, 11 Dec 2026 09:23:23 -0800 (PST)
In-Reply-To: <8df86cea-95f3-4668-accf-61dee96facc7@linaro.org>
References: <20261211155614.730489-1-ericchancf@google.com> <8df86cea-95f3-4668-accf-61dee96facc7@linaro.org>
Message-ID: <18f042e51cfb9d3e.3137322e31362e3134372e313234.d8c61.0000sendgmr@google.com>
Date: Fri, 11 Dec 2026 17:23:23 +0000
Subject: Re: [PATCH v2] coresight: Add missing dev_pm_ops to AMBA drivers
From: Eric Chan <ericchancf@google.com>
To: James Clark <james.clark@linaro.org>
Cc: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@linaro.org>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Leo Yan <leo.yan@arm.com>, 
	Anshuman Khandual <anshuman.khandual@arm.com>, Sudeep Holla <sudeep.holla@kernel.org>, 
	coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Eric Chan <ericchancf@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_092324_911973_2B61C2B3 
X-CRM114-Status: UNSURE (   6.73  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-14.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi James,

Thanks for the review and pointing out the right Fixes commits.

Just to double check my understanding: when a driver only needs
apb_pclk, the AMBA bus already handles it so .pm isn't needed on the
AMBA driver; once atclk was added, the AMBA bus doesn't manage it, so
those three atclk commits are where the leak started.

I'll split this into 3 patches with the updated Fixes tags and add your
Reviewed-by in v3.

Thanks,
Eric

