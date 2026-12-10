Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F49B606A339
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 02:30:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MpWKZ4Tt;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Ow8o6REb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:References:In-Reply-To:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SfTTBhiDulY1PdibQhzWvW+TKx6IzZPbOmUshvyPf2I=; b=MpWKZ4TtbgwR+6xAudP2T3nZx4
	ZV2DlVBhyCiPJ02Bmcmv/BqNGMHI7RFSbpoIasEwaYUGDhStK4E+PBri8GNVrGvg2nSh/O9wqshHT
	xdbiF+vY1BWpC97o5SvuCWcUN+HoZExsBXb1Pi7FkXI0PwElAjLOaBTcpNXIBW04SZG06yAGgYdu8
	ma+hTXpWJ8bdj2nyy8ozCkMQW9aHGZ/n0ME3HaGvHIQ0J3x3wcPMgarQHpvv25Mh7RQO7cFEXQvzH
	tZFZIxSx1puel5W+d7gGoXqQfbpSnNOhtUZxrG2wvqCKa2FRBOHYK9kwif4ZUkpHJ/ZJWd2PMXf4P
	Y0koxATg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbTvR-0000000Di1f-1ow3;
	Thu, 10 Dec 2026 02:30:29 +0000
Received: from mail-yw1-x112c.google.com ([2607:f8b0:4864:20::112c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbTvK-0000000Dhwu-2v4F
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 02:30:24 +0000
Received: by mail-yw1-x112c.google.com with SMTP id 00721157ae682-8b503e2a87bso17300367b3.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 18:30:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796869821; x=1797474621; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SfTTBhiDulY1PdibQhzWvW+TKx6IzZPbOmUshvyPf2I=;
        b=Ow8o6REbsct6u57ZIQWrygFZzeLqDVp91wYcOdMa/eretw+N+D0AqC/hPcNLQSb1Km
         xwuBdPLrVwTrZy+dHYYXXh3exPuNqTxlu+/upy2m9AwHFGi1ECmtzQ9i959Ewzw3KHMw
         ubWmedn5a7XPV1DPs2eb36EG7nClBAVANUGDY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796869821; x=1797474621;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SfTTBhiDulY1PdibQhzWvW+TKx6IzZPbOmUshvyPf2I=;
        b=2VYBPuOrq8QFycNSpkYxt30lmmA/hrt3f/t28fY8ez615QjKjeaTVYmB/2pgfismIN
         lapYuFPYNUYj1mrTPlb+PDuJ/hv3RohQL+hZ4WSwOIein/aw1j4xfxTWddo6hX1rBpK8
         7ltpwGmMbFIONVP//EsKLquZR7xpKf66URNCqHtwPwjpHXHhNwlPJOqets4bOXVKfkJo
         LHEpWZFVSJCYYDAYnk/BYiFz2xoDIvoYANNpxIrusJkxnag5l8/Mn4vvqfaZUgfnINq0
         n9dBpPLfoxB3CTTMs4V4JUd8QDzcekAhG4rNg2j8jrw4YzmARSsSUL+gVj+UxGjlYKf3
         tMOw==
X-Forwarded-Encrypted: i=1; AL+hErEfegQ6lOYNzIJKQWLzGpAV/8TGhF7KlDF5gYsZeXd2j8OyZscR2QQ/xzMucpCJZQDRDh0kDRAyiawyAhala20a@lists.infradead.org
X-Gm-Message-State: APuU4Z84QKs70voGoadFaR6WXLNFFyY3m+z/ouadlDCJ+bdBnRDSu0Dm
	IngapbEuSxUZcI9LcMkviziT6IaQfIRrAIP6UFpyFK+av6Ee0pQ4ctO/05dCROg82iE=
X-Gm-Gg: AZFdTZdhq7oHhSSC2UOa0MPRQTT3Hm9gDhLOYKljPXo0v/Zhetd8HdOseYRJwlxOusV
	FVCRD281vQYL91Xpa20h3XpZHD4UOtzdoecKJ/PNFbAWf2mLTNbJXXgT31xbt6b0lw1c5vLOOTo
	68URLWyu0mN1aHKr1+9HdqiQSQKOkyqDw7WHnJeYVPpiuvZh+YEGBcEsH1X3/C3l1uZKcBHyQ8P
	EINDJiitGgH7BPetsFd5SSQ/g9+B3Hko+dvezCF3OvjoQw+OwKDe0qqdOW9Qa3avmA/79tcYkzB
	pQsXn3qrScTfpYZnHnBXVZ3HAeq3o+re7RwIb8BeihuBLNI9a4SYplC4zaSFGkzUWa7eyBBYrh8
	7p5DUdh1NK1sn9istaYnZ500uhPJy1lWi43foSWU2BnFtodHGhoreLODxMCRe6CvissP35W5+Nl
	q7H0YeG7MCCCKYHf08LgTblX11hLoLoQj1v4v93soVo8R8WUw9nzZfT4UUFkz0A8IWngdw5vho+
	uGG/NPkusN92YMNzqOJ7sbVS51neuR7JENOmX/N7U7VpHODXTf5q0cHqoZII8QO24XI/+fjFloV
	znyG4FFWe7xUDSHcnrN/CeLD30u5PDj3/Dk15n58fZxYqxAsLbwck9/7CTGl8KOaOZXZsz2PN0u
	EuZujO2wGDVLez9jotX0YqipQn6HRgmNnPyRBEW36uICzJ6xtk8ZCWfUPC8ic3ihMosdcVCjPZC
	PlHODz20jGzEGLTTOw/rlXeNuglLepNDd3xdJrNAFGYrL261fCHikqH10ehYgSNZ7rR8/TC1Kji
	bP9Yg8gCPxtRRe6ZRU=
X-Received: by 2002:a05:690c:6611:b0:8a8:c69e:5144 with SMTP id 00721157ae682-8b735afbaecmr22467077b3.14.1796869821288;
        Wed, 09 Dec 2026 18:30:21 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366f1999sm18370887b3.39.2026.12.09.18.30.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:30:19 -0800 (PST)
Date: Wed, 09 Dec 2026 21:30:17 -0500
From: Chris Down <chris@chrisdown.name>
To: Mukesh Pilaniya <mpilaniy@redhat.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>,
 Andrew Morton <akpm@linux-foundation.org>, Baoquan He <baoquan.he@linux.dev>,
 Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <tatashin@kernel.org>,
 Pratyush Yadav <pratyush@kernel.org>, Nick Terrell <terrelln@fb.com>,
 David Sterba <dsterba@suse.com>, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, kexec@lists.infradead.org
Subject: Re: [PATCH 2/3] arm64: kexec_file: register the EFI zboot loader
In-Reply-To: <20261209-zboot-loader-v1-2-a2965470b6f1@redhat.com>
References: <20261209-zboot-loader-v1-0-a2965470b6f1@redhat.com>
 <20261209-zboot-loader-v1-2-a2965470b6f1@redhat.com>
Message-ID: <axoOucFwdb5wnE0X@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_183022_769457_C69EBF29 
X-CRM114-Status: UNSURE (   6.37  )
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>

