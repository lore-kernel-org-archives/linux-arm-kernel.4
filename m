Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B18B606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 14:03:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yNhyntzh;
	dkim=pass (1024-bit key) header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=pqoQmAuv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IFY87zM/WIRZ7LSzE1VU07tyTfJrhrjaBkhgNjzPFPk=; b=yNhyntzhHH09cn
	nuB3uvJ8RulGjAQWJhl7alYtC3bpcwSaelNwgk24GdwJX7vBLl/t6NVKhm72GH3bUOCa/b9VafClO
	l6B1j7/qU7XjrG3zYUdt+fLvpjnFVEC4RqxaTR327l8o3sMv1QxDUOmykTZ1nkCmPDlAWAFXtU4s4
	nR3PDHWykPdGvWqZx5PT38OwwhhhbqoN2tJixlo2T7LDrWb6Z348tM6TOWDYnALqLg/J13771OX05
	7Wz2FqY8gG1mAaL5PI1uNJjpZHYQsZ89lgFj2r8lDy446Ru+Crw+/MJnTCZdl6PHfsDY1KTBPzDCS
	BulWJyS7OfTuFQ+vVyxg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjGkg-000000009q5-1xS6;
	Thu, 31 Dec 2026 14:03:34 +0000
Received: from mail-dl1-x1233.google.com ([2607:f8b0:4864:20::1233])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjGkc-000000009pA-2zmp
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 14:03:32 +0000
Received: by mail-dl1-x1233.google.com with SMTP id a92af1059eb24-15ea896ddc8so9713610c88.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 31 Dec 2026 06:03:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=furiosa.ai; s=google; t=1798725809; x=1799330609; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IFY87zM/WIRZ7LSzE1VU07tyTfJrhrjaBkhgNjzPFPk=;
        b=pqoQmAuvbo8Ls7ch0dxdmVDgZ93rGH1RvEqcRhWWsXt4/L0aTKZ340dxdQT0Vo59Hi
         TYn43bJPE37c9JxlMNYUdH1Vcq4Iozxz81+p5ddb7J8r/xmWvUTdL2P+qTott7gTFSgS
         UTIyOJlhudSwPwcnjR/E1x3w3pxU4XkfFaQjY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798725809; x=1799330609;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IFY87zM/WIRZ7LSzE1VU07tyTfJrhrjaBkhgNjzPFPk=;
        b=E9x3ZkzKiwqhU0bL/I4UWR5byZS5r80YqiLqGRcMJVOYainT1J3z1gcZ1jwk3YrwXV
         u40xySfvnQJ9+CQ5+j0oJR5j4VpbYm/gn8rYeg8bKnAPPaTgM2bT9C759Nd+aB+ukVqe
         Hwljpy7g+COugwpaEv9D2fT1E5Wtz2gkPBbcKgS9ANpIFIbv0NzSM3Enoz0Qeyj0LcFw
         9gJ1eTkyNbb6ooear+nu5UV3289NQ7qTm+i1bKXsfv9h9tmOOan5NF2C6s9D5t9Ldo1L
         ok+dDsispN/UOmuYWk5GnMIPpQPGkycXRxunzOyLMkmEtX5yIZAYfe6K4gOJsofS1IOV
         nyvA==
X-Forwarded-Encrypted: i=1; AL+hErHLV9Kj/rDqDOUndx9GIpM/WO2MD56a411f4i3fHofdjrMgnewbmhghlR5MDfAyGq3WhoREASnQFdC2TWubYbUq@lists.infradead.org
X-Gm-Message-State: AB4q+uGwIPfl+/1sm9dWPvsnJI7huYQCh1ET01UyfC29nw0T38luRG+F
	cSh8adfw4QMBczMNe9Pb4IJKr05RyC/tAuRcqEZ4zgb7exbgkoWHWNNutCLg7Nrg8TE=
X-Gm-Gg: AZFdTZeA8CDPoCru2Qcl+4iKq9WbZel5zD1GiL4mEZUt6tpqSKcHziSwIKEtrKPmkbn
	8ffCkJ47wXR7cOlcLcPYiOcpEz/ZjEwp1N+A3akbuMZ7QDPJWhLI5ibdIK9FFZPEQWwgWsrolan
	qGPX5OHJ/5wH44R/R9DGnSNspkptNiAd7w9v3q8QkIvi6yi7uHjni1DzchE3SDwoydV2K0gUjaa
	26Kdap58IkXZE7lsj15sm7JQjXkyf7CT/Xak220rPJVaGyrLJSdXvyyfD5NdBKXLOUy7xPogOgq
	sEY0cEWlpwGLe+xLkBaEFR2ZyL80msYjyAgDIoNkVEmnaAY061Ok716Nm+VFkIW4HorbduUcR9i
	MyvsaqlL1+c1xZbIAIBqW36f+UFCdGVyLZRqnERKX3PUOpCazh74x53XhzAXtypBGstKOVcVOYb
	miKhLiQJ4m1/InJCtI8i+TzbAd61g4Y7ahgSoVgb/59R1ApGE7I5e/4j+GxxXdYou3gde7Wvq6d
	Di7j0FAhayeDhgak3lyTeOPeH0XAd0v41T3aBc7MQhNVDtKbsfd/Oy3CUFKN+0OwqxI+fzktDZG
	75JQp7KYLkuGuCq5rKtJKU39vefbqkLy7rqm9Sjrll8lem810XagVaVIuJHRjUTmQqL9YedNOtp
	+Ri79BKd/gn8G/R+7QNfZnQq8gHv68+PAAQ==
X-Received: by 2002:a05:7300:3082:b0:38d:ee1:4198 with SMTP id 5a478bee46e88-38d0ee1461bmr40544971eec.22.1798725809257;
        Thu, 31 Dec 2026 06:03:29 -0800 (PST)
Received: from rock-5b-plus ([61.83.209.48])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d267a474csm71835047eec.22.2026.12.31.06.03.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 06:03:28 -0800 (PST)
From: Sidong Yang <sidong.yang@furiosa.ai>
To: Utsav Balar <utsavbalar1231@gmail.com>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Igor Paunovic <royalnet026@gmail.com>,
	Arun Iyengar <aiyengar1990@gmail.com>,
	Gyeyoung Baek <gye976@gmail.com>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] accel/rocket: Tear the device down after the devres of the last core
Date: Thu, 31 Dec 2026 23:03:09 +0900
Message-ID: <20261231140309.521956-1-sidong.yang@furiosa.ai>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230104711.12a127184be9-utsavbalar1231@gmail.com>
References: <20261230104711.12a127184be9-utsavbalar1231@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_060330_758765_6EB3E82C 
X-CRM114-Status: GOOD (  13.11  )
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
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 30, 2026 at 04:17:17PM +0530, Utsav Balar wrote:
> +static void rocket_release_device(void *data)
> +{
> +	if (rdev->num_cores > 0)
> +		return;

The ordering looks right to me. This overlaps with two pending patches:

Arun's "Serialise core probe and removal" [1] changes the same code but
does not fix this bug. On top of it, this function has to take
rocket_cores_lock as well. rocket_probe() already holds that lock, so
devm_add_action_or_reset() would then deadlock if it fails and calls the
action directly.

>  	ret = rocket_core_init(&rdev->cores[core]);
> -	if (ret) {
> +	if (ret)
>  		rdev->num_cores--;

My "Count a core only after it is initialized" [2] conflicts here too. It
increments num_cores only after rocket_core_init() succeeds, so with your
patch the error path can simply return ret.

[1] https://lore.kernel.org/all/20261206-rocket-fixes-v4-4-75a6279bce98@gmail.com/
[2] https://lore.kernel.org/all/20261206025407.560876-1-sidong.yang@furiosa.ai/

Thanks,
Sidong

