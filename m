Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BB77606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 04:00:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YPS1xBmO;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=lRY/+jFo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ms6UjMxlo8RcuC+dbVxdcH5/rPsY6VZkI+y2eZ9o/zE=; b=YPS1xBmO4R927X
	st/Ja+B+n2v6YEic6zA96k7COadMEIdBBMXfW8xMCWVw5HRVsiIZ5wUoyxvIpW3SkKZhqo4DLBbO2
	wHPeJWRy2r9CTRHokrg6hEhG5f3x3/bTv+kKBAT77AIZPZc81qMzRp0QGnb9UiC/kyhvJqjJQx+HI
	+/HMBufgHO49L3WUU9vH7Rly+hu8/SQi0/9u/9Pm+UKM2I5oyidTRgGWYeCJRV6qtcEypdNs/o1sd
	7L0L7S9OWihc+fGwgAvLsZUb++6LF0pAUnrbAw2Npvq7luYRRxwzRg2MIE4jkezufxestcvGuY4n+
	/Sd8cUVHuhmju/sIWkYA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaPtu-00000004ZVj-0NnP;
	Mon, 07 Dec 2026 04:00:30 +0000
Received: from pi.codeconstruct.com.au ([203.29.241.158] helo=codeconstruct.com.au)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaPtr-00000004ZVA-1ILg
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 04:00:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796616017;
	bh=ms6UjMxlo8RcuC+dbVxdcH5/rPsY6VZkI+y2eZ9o/zE=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=lRY/+jFop9JU7EL4/XHixh+K5DUjZ1IgDWL46yN7sT6vrAVAlrh5xogJaJBYVsY7a
	 A6mUaJ2I/Y+8AEpaHMtOr08sSLaDunUCk8LF0tOkrD5yFpzpsHhqTz/CLPdSW7Pcvh
	 zr3FzUhUkdSK/5JJMV9C9JCFt1KXq8w4fvfH/45e573cXU85/1qyGsj+WmnXTCT4+P
	 isfb5+CgCDIfzz4QjIiqJ0LhlOG2Zt81G/gKpxDUQpBhwN7LcYrqYQzL+yRRNrJSae
	 TQQJN0eFc2Tb1zSt9BDAYirMZ+F5eE4FqFz4e/MFnO1RmAJTkbj8Cr1fkrqr81b2Nx
	 VuD9rK3fbObXQ==
Received: from [127.0.1.1] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 0FD066062C;
	Mon,  7 Dec 2026 12:00:14 +0800 (AWST)
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, 
 Dawid Glazik <dawid.glazik@linux.intel.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
 maciej.lawniczak@intel.com
In-Reply-To: <cover.1795114204.git.dawid.glazik@linux.intel.com>
References: <cover.1795114204.git.dawid.glazik@linux.intel.com>
Subject: Re: [PATCH v6 0/3] ARM: dts: aspeed: Add Intel AVCRP and JNCRP BMC
 platforms
Message-Id: <179661601496.3080525.3700341792338017875.b4-ty@b4>
Date: Mon, 07 Dec 2026 14:30:14 +1030
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_200027_552019_199A9A3D 
X-CRM114-Status: UNSURE (   9.13  )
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 19 Nov 2026 20:19:37 +0100, Dawid Glazik wrote:
> This series adds initial upstream support for the Intel AVCRP and JNCRP
> BMC platforms. Both are x86 server platforms with Intel host processors,
> managed by an ASPEED AST2600 BMC.
> 
> The first patch adds the board compatibles to the ASPEED binding. The
> remaining two patches add the board DTS files and register them in the
> ASPEED DTB build list.
> 
> [...]

Thanks, I've applied this to the BMC tree.

-- 
Andrew Jeffery <andrew@codeconstruct.com.au>


