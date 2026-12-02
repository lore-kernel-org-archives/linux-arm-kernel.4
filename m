Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95B33606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 10:27:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nVKIuKS3;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cnCsuisK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1vMhtGiw+TxmnqQD0QSOVwQsnir6GqVtBkRr1uuAcDc=; b=nVKIuKS3ODPg89SJPVzO2uzKM0
	lw9JOMZZZscz2Knd5vyieiNtxDZw4qOuh9CV2giQn8TMNUvaNvhXbiGm7j2OIg45ie1W5GrSec8dz
	2N7K79HuLgVPbmGbdgXEuzkUXcz+uyv30lT+yA4KxaKdmIG7pUVTrs2Rq67fgO03pdv+UuVsEMus8
	KY5J/DnSqupzIDxXQ72ImY21o6T5BqlwVmyE8FQm10Qc4SRLJIpQcTxZ4dnW7iPMS3yPeQSxY7ReY
	5+alEZWyvw3I1ff6YJcVTneLZppXueg6cry7PeILL9376Gd+91XoTz+xGaKCvaIFpvUNjxmC+UEqs
	AEaVWCyQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhYN-0000000B9YJ-0Nqs;
	Wed, 02 Dec 2026 10:27:11 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhYK-0000000B9X3-0zWg
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 10:27:10 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so18901085e9.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 02:27:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796207226; x=1796812026; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1vMhtGiw+TxmnqQD0QSOVwQsnir6GqVtBkRr1uuAcDc=;
        b=cnCsuisKlaA+B0I8jVBQZdv7BCwsvVfHE/sBMT91346Y+EZDWE1s8Jn/b+AdPPPgRd
         2s65Cu8E7GYrKZHHswXa4uAEYwHqNGxqt1umyjwq/QfYE6W+b4coD6sJJgHMU+PQtchc
         Eu6BpONNYd2B3AKw4jGbC7wIjcV0C9qAbcexQgGcsa2jLI150pHFlp6B2NX2kVYhoX7W
         DhZPkVWI8tzp03NSwvVGKfVW/JUteRSh5gr35dxkP1CHKkIoavD04izoxXFgRWEuT4Lp
         2MaWQt42ZaZCqaoh2YU19HBkkjA6hR6okpR3s1SMSDamGx5bBdd3DZyIxedTCyVkcPpM
         cc/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207226; x=1796812026;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1vMhtGiw+TxmnqQD0QSOVwQsnir6GqVtBkRr1uuAcDc=;
        b=QwbBRrA1H5x08AKItnzQAhb/SpvC/DxTAbA4qw0I9VBnh2r46V9w6v9eI9gcINXCt7
         aelsRM9NswWMD8kjqeX8bz6nm2xp1kybWqpuwWK/qm+Us1T7dhwvSwdYDcyn9EdC/Iho
         x+Vct+ewnlFHf6phih50TmyB+JvvDWEQmp1RzG536g7xFi0yJs3fIhV8X0CcEe+eY2T9
         pHtnyBhsZ8OiqaajgmF3w4xgC4lxcrAun/VkHbe9A62lX0meH2XmGradGRSvOGb2BNV1
         WDSNv5qsl/S7dmWi4XBTmP4/o9H5mdtY5y8z1piegOVQxtF17eynxaOcNzIIp7pXkd+E
         vYUg==
X-Forwarded-Encrypted: i=1; AL+hErG6RpjmYzrulCdE2oH48Snlg/0bwDB9PbY9PHe5I+KUctifH9kvL+YV1qbw+695hRUzz+co7bH8eSXwxqloBiXQ@lists.infradead.org
X-Gm-Message-State: APuU4Z90IY/NqRjkf11Z0D1HnhsecGnEefsgvD+xf4aBxZQFYhW+sjOa
	0ngrc/XrY+JvkhSiJFaHleVQZ/RNV3BldSmLFwfHxQiFh09LzjBmtT4qxXh46QJnQQ==
X-Gm-Gg: AZFdTZcSFd+JYrNDUR30WVU7W8fswR1B0/d4pZMbnnGUUrhY285stAcsHGtGB45Rd4f
	l9CUvyzD7Yt2EWY0xLoVS3t2LcAL5Cw2EUWqc29G2VShqi80e/l1IMhlRRAU0slQQEBOUHwOJau
	VzGWT8pa1+WGidUAb2s34WIFYa5wMiWz4JIiJpJ07kdNTxuHo2CsA6YhUWpp+YiSvMJq+dyvQsb
	lZehqMXZR/haUyPMrDcARcEu8BznbHu1xE9TcgxVP/Uum2pJJz7IHyIhBC/HHg+tN88cpTpx3sG
	EEhI7iY0RwDu7UUmJetX2n1v/2SYTSkCrgiBV1AfN74j1L73Ql48kOLvE6LbFGt6iQ48mwAnpOj
	YpZHMqSXjqSALC5G3FvSwS+phDSm0GPCbXq44KcT5mRxDB7gR8KN0GAtc62QS73M3BVEHckL1Se
	tLIHn3GFiL9EvchKo6hNHuA4eTIzVh4QaJ/KRiI+qDZ3V1KLCTstpnvS6SXDgjdp6t+m/H5Kdvu
	QiA+RO8y0eBIJDI7+b3jvyLHLsinokIhacKiy1nu331i/GMfpUhBFOz/hQgR1cfUFePo341R5Li
	IOCyJt/eLQf1RY82wSYYqWRjeBpORMnrkRzIxLmuWxSfn5oHDWg8S6J6Dgla6I3o+5NdWHjH00s
	7njInqfEl57DQN2AQh+K6
X-Received: by 2002:a05:600c:4585:b0:4a1:c6f5:2450 with SMTP id 5b1f17b1804b1-4bb8881b8e4mr816292445e9.17.1796207225798;
        Wed, 02 Dec 2026 02:27:05 -0800 (PST)
Received: from google.com (0.182.34.34.bc.googleusercontent.com. [34.34.182.0])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b09bsm2007063915e9.4.2026.12.02.02.27.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:27:05 -0800 (PST)
Date: Wed, 2 Dec 2026 10:26:57 +0000
From: Vincent Donnefort <vdonnefort@google.com>
To: Fuad Tabba <fuad.tabba@linux.dev>
Cc: maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, joey.gouly@arm.com,
	seiden@linux.ibm.com, suzuki.poulose@arm.com, yuzenghui@huawei.com,
	catalin.marinas@arm.com, will@kernel.org, kernel-team@android.com,
	qperret@google.com, weilin.chang@arm.com
Subject: Re: [PATCH v5 25/25] KVM: arm64: Stage-2 huge mappings for protected
 VMs
Message-ID: <aw_ycT5_r5CFcASQ@google.com>
References: <20261130155710.2371874-1-vdonnefort@google.com>
 <20261130155710.2371874-26-vdonnefort@google.com>
 <CA+EHjTwnn+KoZ71UO9ZVRDfNyB8G+2AHupUSRK=kj6YOhJTqXQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CA+EHjTwnn+KoZ71UO9ZVRDfNyB8G+2AHupUSRK=kj6YOhJTqXQ@mail.gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_022708_281062_455D1DA0 
X-CRM114-Status: GOOD (  13.23  )
X-Spam-Score: -17.6 (-----------------)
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 09:01:00PM +0000, Fuad Tabba wrote:
> Hi Vincent,
> 
> On Mon, 30 Nov 2026 15:57:09 +0000, Vincent Donnefort
> <vdonnefort@google.com> wrote:
> [...]
> > diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
> [...]
> > +static int protected_pkvm_mem_abort(const struct kvm_s2_fault_desc *s2fd)
> > +{
> [...]
> > +        size = s2vi.vma_pagesize;
> > +
> > +        ret = account_locked_vm(mm, size / PAGE_SIZE, true);
> > +        if (ret)
> > +                goto unpin;
> 
> I'm not sure about Sashiko's report on the locked_vm accounting here
> [1], worth fixing?
> 
> Cheers,
> /fuad
> 
> [1] https://lore.kernel.org/all/sashiko-outbox-241597@kernel.org/

Yeah, I am not sure yet. See my reply to Sashiko's email.

-- 
Vincent

