Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA541606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 10:24:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cxc18ne6;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LmpGxWZI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=gEEU/Ui8ZXjQ8VHoGITozyXnYb7hmz2WYmfTTGN29L4=; b=cxc18ne6pLKV0s
	VX0Qs/AJAmSPEuXO0FCEs4FDB0LGuqu7kgo2fbXF0lXMorsXHd2dZuXBKIONS9kLI83NVZHc6YeVH
	t3E7uwY/l3rcE0BqilamGHT5L1sBmEzdBVn0ToK/hETm3r1ZV15vxSKNTzlMCDIPe3phNa0WLsagd
	EQZxZmEAhcEwS6LRKRUVhmFzzcSfX/QXHDo6zBRPQ+cClDbmpJV5lexlo8Cttp2dVReytfZ7wk9k4
	gl3tXdq9U1u+G5aBr8kN8ANBMi9PYUuBJguLuCtM1rFzg8no5YexjKNqxQbaQVVVoZ6T7bMwVkR0G
	RdEvIkcTBfwNelD5NLnw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxnQ-00000000PU9-3Av9;
	Fri, 11 Dec 2026 10:24:12 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxnP-00000000PTi-1lVV
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 10:24:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 783E66284D;
	Fri, 11 Dec 2026 10:24:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 291FD1F0093B;
	Fri, 11 Dec 2026 10:24:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796984650;
	bh=gEEU/Ui8ZXjQ8VHoGITozyXnYb7hmz2WYmfTTGN29L4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LmpGxWZImtRgsuMIvoJTfEz5pfgo4WVsc9vThox1wNNFI3FYFFwqOvKyC+E1K+9Cf
	 DNfCfbMguvytAphqaIkMjohgDDJN/RwxndCD+VHxCMVmh4xyA2NxfTiZ/cyMsAWQGX
	 s2fBXb4/7vrz3HyW2RRE7jplMr5hF3Y+M2mIxS01JMPobyWIU7y9PgdH4Yl1iORlS3
	 rCv24/UyIOORtqT1X9lVysdabAg/iD2wJVWY9Ih5wN76bE9M9OiVPVAIeGNf8mPcxv
	 LJJU9b0D8vUazzXM6hDS/JFSKDKbZrEqrwo6AG5WD9zJuAmOTv4r+yVK+S3rHAQ1eV
	 yPLynM5V/Em9w==
Received: from sofa.misterjones.org ([185.219.108.64] helo=valley-girl.lan)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xbxnM-0000000A3gj-1kGj;
	Fri, 11 Dec 2026 10:24:08 +0000
From: Marc Zyngier <maz@kernel.org>
To: kvmarm@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Marc Zyngier <maz@kernel.org>
Cc: Steffen Eiden <seiden@linux.ibm.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Oliver Upton <oupton@kernel.org>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	justin.he@arm.com,
	Dan Carpenter <dan@pereq.eu>,
	stable@vger.kernel.org
Subject: Re: [PATCH] KVM: arm64: Revert "KVM: arm64: Load the vcpu in KVM_SET_VCPU_EVENTS"
Date: Fri, 11 Dec 2026 10:23:59 +0000
Message-ID: <179698462867.2285069.213381761548193077.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211095007.2284301-1-maz@kernel.org>
References: <20261211095007.2284301-1-maz@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-SA-Exim-Connect-IP: 185.219.108.64
X-SA-Exim-Rcpt-To: kvmarm@lists.linux.dev, kvm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, maz@kernel.org, seiden@linux.ibm.com, joey.gouly@arm.com, suzuki.poulose@arm.com, oupton@kernel.org, yuzenghui@huawei.com, fuad.tabba@linux.dev, justin.he@arm.com, dan@pereq.eu, stable@vger.kernel.org
X-SA-Exim-Mail-From: maz@kernel.org
X-SA-Exim-Scanned: No (on disco-boy.misterjones.org); SAEximRunCond expanded to false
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026 09:50:07 +0000, Marc Zyngier wrote:
> This reverts commit 5651590be08a6dc7e36cbef415c8f23af1cda4d9.
> 
> Directly loading the vcpu on event injection opens a can of worm:
> Nothing says that the vcpu is in a state where an exception can be
> reliably injected, as it may not have been initialised yet, and
> the state is essentially unknown.
> 
> [...]

Applied to fixes, thanks!

[1/1] KVM: arm64: Revert "KVM: arm64: Load the vcpu in KVM_SET_VCPU_EVENTS"
      commit: 751b8a1fd1bb19d7523f29b8ae1b666d1dc92b1c

Cheers,

	M.
-- 
Without deviation from the norm, progress is not possible.



