Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E876D606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 14:24:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=StFyh4Yt;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=U4ijdy1Y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8FgxOUtUbPLH0XEkpZSaZh2w9GujgKzCsoXbmGv8MmI=; b=StFyh4YtlcfV7SIhCqdn0j6RnG
	r0TTYSM7BvnKhNXrGH4PJQul55Mq2p8iB7vEwZG5pjm1PkSMj+RYHdD0QA928k0U2ia9IM8CPrXvf
	zcb/mpykL+Vg+3L8pNFGOgYoz1iQsBKRa0VC7jRIDJP9oWzsCECSK0FhqzilYpKseooVFnEQ83D2U
	r/8Rks4rWr5appux9JsRhMqRcnWSf0hUCBLBxcDdYBaOzkCXSiDXOs5l/aa14K8zRRAZL8crXJcuG
	6/Hkl1wp5yuttJyiG5rrI1bYEgoQ4zpa4I+r+SPgG9ITrEF+dthMqPQD2FBfhJsNnlEaoRpSrgXAr
	lNmWWzWw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeCPD-0000000H2rp-1l56;
	Thu, 17 Dec 2026 14:24:27 +0000
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeCOc-0000000H2PX-0ogg
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 14:24:02 +0000
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4bc3442ac14so5294195e9.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 06:23:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797517428; x=1798122228; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8FgxOUtUbPLH0XEkpZSaZh2w9GujgKzCsoXbmGv8MmI=;
        b=U4ijdy1YpLtBajIZAAuL5IPY1NSSgkAO4RGIBkpC56Q1r6slhkw3utCR538vK+173F
         NNnRMfS9NVF8EqRUFLfWnosTHCY8LHs9QX5KpGLLoZVuJ34WuxLtlIrx7jraVlfPOeIv
         Vsh59zPzUBSvTKH6ZSACwbmuWEDyzDY+VaD5g9vmuCBB1Guztq7w9cP7eAqS2EYbOj9/
         94KZqGSx2SypWPA2lFUXbT3BBEeHC6arljSfrvCztJ3u+RmgmoQEmgEcJfM/7keAXw6k
         IItwVx1Gi88ZhdNpSGaY2cDDjKSr/Iq/YY/AHFfVnWp9TlPDfq+8DJfeGBwaqoWl3Sib
         Ui2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797517428; x=1798122228;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8FgxOUtUbPLH0XEkpZSaZh2w9GujgKzCsoXbmGv8MmI=;
        b=mGj1wPiI6oqIZQm/Ly3oHGSJll52W0AZfQ8ZQc3j8t5KpkbOLG0HhgFzH4NC6dte+M
         C3XYtLVDuXTfUgUk7geLq/vCqZa18WNcYEw7zFB1T0A7N6ej+K2ftXxXjYtr/TK6Jmap
         IpP+6PoQHFVKjYSFsZFHnFoaW49ZgaInIXbi2HnHGdzg2Z5lfR7WrUhn7YLM2xZPmbq/
         Cd2eJproXtAWKDSjpIqq7roSqQ0ApiZ6kOpZES15YlwZEn1BGCl6yuy5f6bBjK5EHVhE
         u39r8VLQhQURN9kfVC7PC2ee3W2KwoJIfyYQWmlQ0EKCUOOsrikfKd/09S0CMYCnvM98
         jjNQ==
X-Forwarded-Encrypted: i=1; AL+hErHyUnfRychfdD936lzmyv1g1zijrZC8yyHrikbf9W1Mt24WggG9Tf9ZcQjZ2AUuS/1UFA+Mnm/a06tgNY9DMPGq@lists.infradead.org
X-Gm-Message-State: AB4q+uFtLm+HX42aEig706m21u1xcxYG3tTRdhCfs6y2PpOR0B+gUgsN
	8KKDYQ9Vs32cWNhk+dgBjkT5iFSdZTTc/LBNVc8DlcR9rXQ9O0To51MKUG4jfAdUbtI=
X-Gm-Gg: AZFdTZde5PZEei/ZgyBP3c1DN+ctbDQjJXfM7FTJj/s6jeJ5J3/RK66pr+Cxz0QxUkC
	a7IRfJ3o0ns551PO4j3cZ7b4EtTIqp+0x5zgYq2YSwCSXhnFV9cDA2CzJDy2RC1QfNE8bm7E3VY
	lIBzIjw729dBRxU0D9wZiehBy3pJoy/F8lJtvigNIUEVnY7OKOPrFRJ3MqExBeiZ01qbKJw07lG
	0DiYekx5+GtvcwrYZ78v5wBrRoP3B3SFaDyrYtjZhFkPJFB/3vIpPelB+fA6e4FmSSPc+C+oUNA
	q5Q1MrJRkqD/7t9praX8g5J+M1KZomZ5mzz7r9wZ5rW5AuyjrMPH+8qQbqJsRZB1hfLdOzwgMSp
	So2zutgaP5oXPJ3PM3Rg+3og3UC0s/qA8FXOS8j43QAagTgnHuNekoqBqbE124QjAMdq12ar6Tl
	viyEfAz4K9yykhNBR2qRpV0smmgH8x5Nec0Rpq2oaoXQM6Ik0JKxTGOpqCEYU78+e2IoQgHTYZK
	V4BsFPf8yq07lw90LJWqA0aTtcFy91SrBnu/j+hgpXLsbgM1nZgGLLX2ESxcKjCo4KnqBJWHSZo
	tjAt0buZ87d6UmxhOjKqWLWyXGJ8d+rgX8sZpb/LNw==
X-Received: by 2002:a05:600c:4e86:b0:4bd:8d8c:26cf with SMTP id 5b1f17b1804b1-4bd9e0bbaf9mr40469715e9.8.1797517428105;
        Thu, 17 Dec 2026 06:23:48 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bd7ec72sm275321245e9.2.2026.12.17.06.23.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:23:47 -0800 (PST)
Date: Thu, 17 Dec 2026 17:23:44 +0300
From: Dan Carpenter <dan@pereq.eu>
To: Vincent Donnefort <vdonnefort@google.com>
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Quentin Perret <qperret@google.com>,
	Karthik Bhargavan <karthik@pereq.eu>,
	=?iso-8859-1?Q?Cl=E9ment?= Blaudeau <clement@cryspen.com>,
	linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev
Subject: Re: [PATCH] KVM: arm64: Accept a full size pKVM fixblock
Message-ID: <ayPwcPSm8N-ckVLg@stanley.mountain>
References: <20261217-arm64-pkvm-fixblock-exact-pmd-rejected-v1-1-1a8976c3322f@pereq.eu>
 <ayPpBO_f140W-WF3@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayPpBO_f140W-WF3@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_062350_299412_1A4581FB 
X-CRM114-Status: GOOD (  14.48  )
X-Spam-Score: -2.0 (--)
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 01:52:04PM +0000, Vincent Donnefort wrote:
> On Thu, Dec 17, 2026 at 01:52:37PM +0300, Dan Carpenter wrote:
> > We want to accept a given block if the offset and size are less than
> > or equal to the max size.  This code only accepts for less than so
> > change the < to <=.
> 
> This commit message doesn't really explain the actual issue. The existing check
> skips a memblock whose end is PMD-aligned and whose size is less than 2 *
> PMD_SIZE.
> 
> The found memory is only temporarily mapped and the loop would just pick another
> memblock. There's no real world platform where this would entirely fail.
> 
> So for the correctness, sure... but probably without the "Fixes:" tag.

The Fixes tags apply whenever there is a mistake even when it doesn't
affect real life.  But, yeah, I left out the CC to stable because I
couldn't test it or see any evidence of users complaining about it.

regards,
dan carpenter

Ps.  I invented the Fixes tag.  :)

