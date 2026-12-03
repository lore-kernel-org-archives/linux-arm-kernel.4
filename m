Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 736F6606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 18:34:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FuP1v+TS;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lEaH/KEI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7WbAIoq6nZSZDvaDa0TWVkBHqzdt693kkjMOgHVaGBY=; b=FuP1v+TS/dnK7jt64ZD8NdQk9P
	md6v35bkmdVkF9o7eAPe4f8Uny54G2H+ue7Gy74gQ3ZeypGoRcyNoHS/IYWIJE6Gg9JrCVfsd/Mlv
	nyFFInTqjYhBON7J3K2Ud3ZhdcheOOjlMCzlYWX7w4+Zk5wx3viAc8vhrl7yFdWXp2x101npIaKzw
	4hDKOFVD3T42SwCZ5Yj3eJOTmQ+2p6IJP2p7rAlnETHZLh18umxGrFX4RamsUxikEaQ+kicA5/oP0
	BZVysfG1yb0Y7hQGtuUN+PjRej3EZAo6sOEJ7xqGE97TrXvyFdEYcigJ4VP/0LxlzyiEXlZE/JZz9
	RmrNhzkg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZBdL-0000000Faez-05Yg;
	Thu, 03 Dec 2026 18:34:19 +0000
Received: from mail-ot1-x347.google.com ([2607:f8b0:4864:20::347])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZBdG-0000000Fabp-2c4G
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 18:34:16 +0000
Received: by mail-ot1-x347.google.com with SMTP id 46e09a7af769-847e2926d94so392745a34.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 10:34:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796322844; x=1796927644; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7WbAIoq6nZSZDvaDa0TWVkBHqzdt693kkjMOgHVaGBY=;
        b=lEaH/KEIDLfO+0CkgZLulK8EOZqWQ21zVEW7/cE0mfmL/tTik5grJUs5D2apSwmokg
         CuKZBMOwH+n/hKmcrRyjPuMUdqWMS1OaXEQnTVeU/Z1LtHWuabUvhqIQQwkUFRvqXem+
         jUO7+7DzKanqPg2Upg7SnzmaoXva6/eCWuHAfqc7sGskT8/zE9vcprjl1K2lRfEaMsUF
         q5vsN/F4Vjf5ofgqrtRoiXdw7v39b/kZ5CkPS3pVoFSE5S7ol7mM+raUXngr3EVy3fXN
         PPCXStDKn4GJzqtHZLm0p+eZoP0kQTLK/+CAXeBafnn5y/a/BG+PH7XyzHhxeNmVOtsU
         tXBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796322844; x=1796927644;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7WbAIoq6nZSZDvaDa0TWVkBHqzdt693kkjMOgHVaGBY=;
        b=wHPYugbr617jMRQxGF4LWgC+EwiAJZBhuZ8yJJg+DOJW/0q1RAjHU+K8oMgNfBk2LB
         2ae0ep79LkMNuNPvELNk5iOZrI4mqoVaoGElr94m+wyRrIcmnIdcAoiU6/SWfK2b6TdP
         OpEe8zfoa0rzHzgVYRW6LefUiWmGM31hyTZMzrTWyXhDMvwL80V95oaUwGZWVbIK7y0K
         lko43BSAUBUU161tzjSRfiNoRYe5C+TXk2ANZATjwN4rhJGPy/0fSgFkQMUnJz8bOqh4
         Jp3UIvj+rrUCG9e49nAaKXSQbZ4itWDzliksZFUeIj6OGvF8JPqf5mUafk910VaavK2o
         PPug==
X-Forwarded-Encrypted: i=1; AL+hErG4eHlMJTNgXKd6JeUQESZodKGTSxELL/+/v7l9JK1W3C/c/hPymVV1o/+06DjDJTN4L2V9enLFimuPMCJu7gsk@lists.infradead.org
X-Gm-Message-State: APuU4Z9prkTkxP1sQLKqNHh5aByH1TWuFUZna27S3z1maBgy2hw2OwCw
	sTN2zN41BCRBge0Q8+Fbe4rrwE+iUHTD5cBHOioRWnUDdZkZOfyhd9hJyqPbEy66fdcOpjkEI8L
	plymsYdajVptUxo5UKbNCEHcp2w==
X-Received: from ioop20.prod.google.com ([2002:a05:6602:2594:b0:9e9:db36:fd4])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:55da:10b0:71a:f794:49c2 with SMTP id 006d021491bc7-71b39501d54mr26992739eaf.55.1796322843995;
 Thu, 03 Dec 2026 10:34:03 -0800 (PST)
Date: Thu,  3 Dec 2026 18:34:03 +0000
In-Reply-To: <aw9rQfH3OEoPPKMg@kernel.org>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261119185215.632334-1-coltonlewis@google.com>
 <20261119185215.632334-13-coltonlewis@google.com> <aw9rQfH3OEoPPKMg@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261203183403.2143499-1-coltonlewis@google.com>
Subject: Re: [PATCH v10 12/33] KVM: arm64: Set up FGT for Partitioned PMU
From: Colton Lewis <coltonlewis@google.com>
To: Oliver Upton <oupton@kernel.org>
Cc: Colton Lewis <coltonlewis@google.com>, Marc Zyngier <maz@kernel.org>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Russell King <linux@armlinux.org.uk>, Jonathan Corbet <corbet@lwn.net>, 
	Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, James Clark <james.clark@linaro.org>, 
	Alexandru Elisei <alexandru.elisei@arm.com>, Mingwei Zhang <mizhang@google.com>, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_103414_701952_96F8DAE0 
X-CRM114-Status: GOOD (  10.88  )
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
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Oliver Upton <oupton@kernel.org> writes:

> On Thu, Nov 19, 2026 at 06:51:54PM +0000, Colton Lewis wrote:
>> +		*vcpu_fgt(vcpu, HDFGRTR_EL2) |= set & ~hdfgrtr_masks.res0;
>
> There's no reason to use the RES0 mask. If one of the FGT bits you set
> depends on a feature that's not present in hardware then it's up to
> *hardware* to ignore the value.

Good point. I'll drop that masking here.

